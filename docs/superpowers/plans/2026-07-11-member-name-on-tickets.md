# Member Name On Printed Tickets Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Print the attached member's name on sale receipts and refund tickets, at
checkout time and on every later reprint (transaction detail, dashboard "last
transaction").

**Architecture:** Two backend fixes in `ViyDeb-POS` (add `Member` to `ReturnModelDto`,
fix two `TransactionRepository` queries that were silently dropping `Member` on
reprint), followed by two Flutter changes (`viydeb_cashier_pos`): map the now-complete
`member` JSON field onto the `Reciept`/`Return` domain models, then print one line with
it on each ticket.

**Tech Stack:** .NET 8 / EF Core (backend), Flutter 3.9 / `freezed` / `json_serializable`
/ `flutter_esc_pos_utils` (client).

## Global Constraints

- Member linkage is always optional — every new field is nullable, and "no member" is
  a normal, common state (a walk-in sale). Never assume non-null.
- No-member placeholder text on tickets is exactly `"Non Member"` (matches
  `cashier_page.dart`'s existing on-screen wording).
- The member line reads `"Member: <name>"` and sits on its own line, right after the
  invoice-number/date row and before the horizontal rule (`generator.hr()`), on both
  the receipt and the refund ticket.
- This repo has no backend (`ViyDeb-POS`) test project and no Flutter tests that
  construct `Reciept`/`Return` fixtures today — don't introduce a new backend test
  project as part of this task; verify backend changes by compiling
  (`dotnet build`). Flutter changes get real `flutter_test` coverage since the ticket
  generators are plain, testable Dart functions.

---

### Task 1: Backend — expose member data all the way through to the DTOs

**Files:**
- Modify: `Api/DTOs/ReturnDTOs/ReturnModelDto.cs`
- Modify: `Infrastructure/Repositories/TransactionRepository.cs:95-111` (`GetLastTransactionToday`)
- Modify: `Infrastructure/Repositories/TransactionRepository.cs:140-156` (`GetTransactionByIdWithIncludeAsync`)

**Interfaces:**
- Consumes: `Domain.Entities.Model.MemberModel.Member` (existing), `Api.DTOs.MemberDTOs.MemberModelDto.FromDomain` (existing, already used by `RecieptModelDto`).
- Produces: `ReturnModelDto.Member` (`MemberModelDto?`), serialized as JSON key `"member"` — this is what Flutter's `Return` domain model (Task 2) will deserialize. Also: both `TransactionRepository` query methods now return `Transaction` entities with `.Member` populated, which `RecieptModelDto.FromDomain` (unchanged, already reads `transaction.Member`) and the `ReturnModelDto.Member` mapping below both depend on.

- [ ] **Step 1: Add the `Member` field and mapping to `ReturnModelDto`**

Edit `Api/DTOs/ReturnDTOs/ReturnModelDto.cs` — add the `MemberDTOs` import, a `Member`
property, and populate it in `FromDomain`:

```csharp
using System.Text.Json.Serialization;
using ViyDeb_POS.Api.DTOs.MemberDTOs;
using ViyDeb_POS.Api.DTOs.StoreDTOs;
using ViyDeb_POS.Domain.Entities.Model.ReturnModel;

namespace ViyDeb_POS.Api.DTOs.ReturnDTOs;

public class ReturnModelDto
{
    [JsonPropertyName("id")] public Guid Id { get; set; }

    [JsonPropertyName("date")] public DateTime Date { get; set; }

    [JsonPropertyName("total_returned_value")]
    public decimal TotalReturnedValue { get; set; }

    [JsonPropertyName("total_exchange_value")]
    public decimal TotalExchangeValue { get; set; }

    [JsonPropertyName("amount_paid")] public decimal AmountPaid { get; set; }

    [JsonPropertyName("return_line_items")]
    public List<ReturnLineItemModelDto> ReturnLineItems { get; set; } = new();

    [JsonPropertyName("exchange_items")] public List<ExchangeItemModelDto> ExchangeItems { get; set; } = new();

    [JsonPropertyName("invoice_number")] public string InvoiceNumber { get; set; } = string.Empty;

    [JsonPropertyName("change")] public decimal Change { get; set; }

    [JsonPropertyName("deficit")] public decimal Deficit { get; set; }
    
    [JsonPropertyName("underpaid")] public decimal Underpaid { get; set; }

    [JsonPropertyName("payment_method")] public string PaymentMethod { get; set; } = string.Empty;

    [JsonPropertyName("typed_discount")] public decimal TypedDiscount { get; set; }
    
    [JsonPropertyName("transaction_id")] public Guid TransactionId { get; set; }
    
    [JsonPropertyName("store")] public StoreModelDto? Store { get; set; }

    [JsonPropertyName("member")] public MemberModelDto? Member { get; set; }

    public static ReturnModelDto FromDomain(Return returnModel)
    {
        return new ReturnModelDto
        {
            Id = returnModel.Id,
            Date = returnModel.Date,
            TotalReturnedValue = returnModel.TotalReturnedValue,
            TotalExchangeValue = returnModel.TotalExchangeValue,
            AmountPaid = returnModel.AmountPaid,
            ReturnLineItems = returnModel.ReturnLineItems.Select(ReturnLineItemModelDto.FromDomain).ToList(),
            ExchangeItems = returnModel.ExchangeItems.Select(ExchangeItemModelDto.FromDomain).ToList(),
            InvoiceNumber = returnModel.Transaction.InvoiceId,
            Change = returnModel.GetChange(),
            Deficit = returnModel.GetDeficit(),
            PaymentMethod = returnModel.PaymentMethod.ToString(),
            TypedDiscount = returnModel.TypedDiscount,
            Underpaid = returnModel.GetUnderpaid(),
            TransactionId = returnModel.Transaction.Id,
            Store = returnModel.Store != null ? StoreModelDto.FromDomain(returnModel.Store) : null,
            Member = returnModel.Transaction.Member is null ? null : MemberModelDto.FromDomain(returnModel.Transaction.Member!)
        };
    }
}
```

- [ ] **Step 2: Include `Member` when a transaction is re-queried by id**

Edit `Infrastructure/Repositories/TransactionRepository.cs`, method
`GetTransactionByIdWithIncludeAsync` (currently lines 140-156). Add
`.Include(t => t.Member)`:

```csharp
    public async Task<Transaction?> GetTransactionByIdWithIncludeAsync(Guid transactionId)
    {
        return await _dbContext.Transactions
            .Include(p => p.LineItems)
            .ThenInclude(p => p.ProductVariant)
            .Include(p => p.LineItems)
            .Include(t => t.Store)
            .Include(t => t.Member)
            .Include(t => t.Return)
            .ThenInclude(r => r!.ReturnLineItems)
            .Include(t => t.Return)
            .ThenInclude(r => r!.ExchangeItems)
            .Include(t => t.Return)
            .ThenInclude(r => r!.ExchangeItems)
            .ThenInclude(ei => ei.ProductVariant.Product!.Category)
            .Include(u => u.User)
            .FirstOrDefaultAsync(s => s.Id == transactionId);
    }
```

This is the query behind `TransactionService.GetTransactionById` (used by the Flutter
transaction-detail reprint) and behind `ReturnService.CreateReturn`/`GetReturnConfirmation`
(so `returnModel.Transaction.Member` from Step 1 resolves correctly right after a
return is created, via EF Core's same-context relationship fixup).

- [ ] **Step 3: Include `Member` on the "last transaction today" query**

Edit `Infrastructure/Repositories/TransactionRepository.cs`, method
`GetLastTransactionToday` (currently lines 95-111). Add `.Include(t => t.Member)`:

```csharp
    public async Task<Transaction?> GetLastTransactionToday(Guid? storeId)
    {
        var today = DateTime.Now.Date;
        var qurey = _dbContext
            .Transactions
            .Include(p => p.LineItems)
            .ThenInclude(items => items.ProductVariant)
            .Include(t => t.Store)
            .Include(t => t.Member)
            .Where(e => e.TransactionDate.Date == today)
            .Where(e => e.AmountPaid > 0)
            .AsQueryable();

        if (storeId is not null)
            qurey = qurey.Where(e => e.StoreId == storeId);

        return await qurey.OrderByDescending(e => e.TransactionDate).FirstOrDefaultAsync();
    }
```

This is the query behind the dashboard's "print last transaction today" button
(`overview_List2.dart` → `fetchLastTransactionProvider` → `GetLastTransactionToday`).

- [ ] **Step 4: Build the backend to verify it compiles**

Run: `dotnet build ViyDeb-POS.sln` from
`c:\Users\wijay\OneDrive\Documents\Work\ViyanDeby\Source Code\ViyDeb-POS`
Expected: `Build succeeded.` with 0 errors.

- [ ] **Step 5: Commit**

```bash
git add Api/DTOs/ReturnDTOs/ReturnModelDto.cs Infrastructure/Repositories/TransactionRepository.cs
git commit -m "feat: expose member data on returns and reprinted transactions"
```

---

### Task 2: Flutter — map `member` onto the `Reciept` and `Return` domain models

**Files:**
- Modify: `lib/features/cashier/domain/reciept.dart`
- Modify: `lib/features/return/domain/return.dart`

**Interfaces:**
- Consumes: `lib/features/member/domain/member.dart` (`Member`, existing, unchanged) — full class:
  ```dart
  @freezed
  abstract class Member with _$Member {
    factory Member({
      required String id,
      required String name,
      required String address,
      required String phone,
      @JsonKey(name: "created_by") CreatedByUser? createdBy,
      @JsonKey(name: "created_at") required String createdAt,
      @JsonKey(name: "birth_date") required String birthDate,
    }) = _Member;

    factory Member.fromJson(Map<String, dynamic> json) => _$MemberFromJson(json);
  }
  ```
- Produces: `Reciept.member` (`Member?`) and `Return.member` (`Member?`) — Task 3 and
  Task 4 read `reciept.member?.name` / `returnObj.member?.name`.

- [ ] **Step 1: Add `member` to `Reciept`**

Edit `lib/features/cashier/domain/reciept.dart`:

```dart
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept_line_items.dart';
import 'package:viydeb_cashier_pos/features/member/domain/member.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'reciept.freezed.dart';
part 'reciept.g.dart';

@freezed
abstract class Reciept with _$Reciept {
  factory Reciept({
    @JsonKey(name: 'transaction_id') required String transactionId,
    @JsonKey(name: 'invoice_number') required String invoiceNumber,
    @JsonKey(name: 'total_amount') required double totalAmount,
    @JsonKey(name: 'amount_paid') required double amountPaid,
    required double change,
    @JsonKey(name: 'typed_discount') required double typedDiscount,
    @JsonKey(name: 'store_name') required String storeName,
    @JsonKey(name: 'transaction_date') required DateTime transactionDate,
    @JsonKey(name: 'sub_total') required double subTotal,
    @JsonKey(name: 'line_items') required List<RecieptLineItems> lineItems,
    @JsonKey(name: 'return') Return? returnData,
    @JsonKey(name: 'payment_method') required PaymentMethod paymentMethod,
    @JsonKey(name: 'rounding') required double rounding,
    @JsonKey(name: 'member') Member? member,
  }) = _Reciept;

  factory Reciept.fromJson(Map<String, dynamic> json) =>
      _$RecieptFromJson(json);
}
```

- [ ] **Step 2: Add `member` to `Return`**

Edit `lib/features/return/domain/return.dart` (keep the existing
`@JsonSerializable(explicitToJson: true)` / `const factory`):

```dart
import 'package:viydeb_cashier_pos/features/member/domain/member.dart';
import 'package:viydeb_cashier_pos/features/return/domain/exchange_item_confirmation.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return_line_item_confirmation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'return.freezed.dart';
part 'return.g.dart';

@freezed
abstract class Return with _$Return {
  @JsonSerializable(explicitToJson: true)
  const factory Return({
    @JsonKey(name: "id") required String id,
    @JsonKey(name: 'date') required DateTime date,
    @JsonKey(name: 'total_returned_value') required double totalReturnedValue,
    @JsonKey(name: 'total_exchange_value') required double totalExchangeValue,
    @JsonKey(name: 'amount_paid') required double amountPaid,
    @JsonKey(name: 'return_line_items')
    required List<ReturnLineItemConfirmation> returnLineItems,
    @JsonKey(name: 'exchange_items')
    required List<ExchangeItemConfirmation> exchangeItems,
    @JsonKey(name: 'typed_discount') required double shopDiscount,
    @JsonKey(name: "invoice_number") required String invoiceNumber,
    @JsonKey(name: 'change') required double change,
    @JsonKey(name: 'deficit') required double deficit,
    @JsonKey(name: 'underpaid') required double underpaid,
    @JsonKey(name: 'payment_method') required PaymentMethod paymentMethod,
    @JsonKey(name: 'transaction_id') required String transactionId,
    @JsonKey(name: 'member') Member? member,
  }) = _Return;

  factory Return.fromJson(Map<String, dynamic> json) => _$ReturnFromJson(json);
}
```

- [ ] **Step 3: Regenerate generated code**

Run: `dart run build_runner build --delete-conflicting-outputs`
Expected: build completes with `[SUCCEEDED]`, and
`reciept.freezed.dart`/`reciept.g.dart`/`return.freezed.dart`/`return.g.dart` are
updated (git will show them as modified).

- [ ] **Step 4: Verify the project still analyzes cleanly**

Run: `flutter analyze lib/features/cashier/domain/reciept.dart lib/features/return/domain/return.dart`
Expected: `No issues found!`

- [ ] **Step 5: Commit**

```bash
git add lib/features/cashier/domain/reciept.dart lib/features/cashier/domain/reciept.freezed.dart lib/features/cashier/domain/reciept.g.dart lib/features/return/domain/return.dart lib/features/return/domain/return.freezed.dart lib/features/return/domain/return.g.dart
git commit -m "feat: map member field onto Reciept and Return domain models"
```

---

### Task 3: Flutter — print the member line on the sale receipt

**Files:**
- Modify: `lib/core/utils/bluetooth_printer/reciept_ticket.dart`
- Test: `test/core/utils/bluetooth_printer/reciept_ticket_test.dart`

**Interfaces:**
- Consumes: `Reciept.member` (`Member?`, from Task 2), `Member.name` (`String`, existing).
- Produces: nothing consumed by later tasks — this is the last task on the receipt path.

- [ ] **Step 1: Write the failing test**

Create `test/core/utils/bluetooth_printer/reciept_ticket_test.dart`:

```dart
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/core/utils/bluetooth_printer/reciept_ticket.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept_line_items.dart';
import 'package:viydeb_cashier_pos/features/member/domain/member.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Reciept buildReciept({Member? member}) {
    return Reciept(
      transactionId: 't-1',
      invoiceNumber: 'INV-001',
      totalAmount: 10000,
      amountPaid: 10000,
      change: 0,
      typedDiscount: 0,
      storeName: 'Toko Contoh',
      transactionDate: DateTime(2026, 7, 11),
      subTotal: 10000,
      lineItems: [
        RecieptLineItems(
          id: 'li-1',
          productSku: 'SKU-1',
          amount: 10000,
          quantity: 1,
          productName: 'Kategori|Produk Contoh',
          priceAtPurchase: 10000,
          size: 'M',
        ),
      ],
      paymentMethod: PaymentMethod.Cash,
      rounding: 0,
      member: member,
    );
  }

  test('prints the member name when a member is attached', () async {
    final reciept = buildReciept(
      member: Member(
        id: 'm-1',
        name: 'Budi Santoso',
        address: '-',
        phone: '-',
        createdAt: '2026-01-01',
        birthDate: '1990-01-01',
      ),
    );

    final bytes = await recipetTicket(reciept);
    final text = latin1.decode(bytes, allowInvalid: true);

    expect(text.contains('Member: Budi Santoso'), isTrue);
  });

  test('prints "Non Member" when no member is attached', () async {
    final reciept = buildReciept(member: null);

    final bytes = await recipetTicket(reciept);
    final text = latin1.decode(bytes, allowInvalid: true);

    expect(text.contains('Member: Non Member'), isTrue);
  });
}
```

- [ ] **Step 2: Run the test to verify it fails**

Run: `flutter test test/core/utils/bluetooth_printer/reciept_ticket_test.dart`
Expected: both tests FAIL — the generated bytes don't contain a `"Member:"` line yet.

- [ ] **Step 3: Print the member line**

Edit `lib/core/utils/bluetooth_printer/reciept_ticket.dart` — insert between the
invoice/date row and the horizontal rule (currently lines 46-49):

```dart
  //Invoice Number And Timestamp
  bytes += generator.row([
    PosColumn(
      text: reciept.invoiceNumber,
      width: 6,
      styles: PosStyles(align: PosAlign.left),
    ),
    PosColumn(
      text: formatDateTime(reciept.transactionDate),
      width: 6,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //Member
  bytes += generator.text(
    "Member: ${reciept.member?.name ?? "Non Member"}",
    styles: PosStyles(align: PosAlign.left),
  );

  //horizontal line
  bytes += generator.hr();
```

- [ ] **Step 4: Run the test to verify it passes**

Run: `flutter test test/core/utils/bluetooth_printer/reciept_ticket_test.dart`
Expected: both tests PASS.

- [ ] **Step 5: Commit**

```bash
git add lib/core/utils/bluetooth_printer/reciept_ticket.dart test/core/utils/bluetooth_printer/reciept_ticket_test.dart
git commit -m "feat: print member name on sale receipt tickets"
```

---

### Task 4: Flutter — print the member line on the refund ticket

**Files:**
- Modify: `lib/core/utils/bluetooth_printer/return_ticket.dart`
- Test: `test/core/utils/bluetooth_printer/return_ticket_test.dart`

**Interfaces:**
- Consumes: `Return.member` (`Member?`, from Task 2), `Member.name` (`String`, existing).
- Produces: nothing consumed by later tasks — this is the last task on the refund path.

- [ ] **Step 1: Write the failing test**

Create `test/core/utils/bluetooth_printer/return_ticket_test.dart`:

```dart
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/core/utils/bluetooth_printer/return_ticket.dart';
import 'package:viydeb_cashier_pos/features/member/domain/member.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Return buildReturn({Member? member}) {
    return Return(
      id: 'r-1',
      date: DateTime(2026, 7, 11),
      totalReturnedValue: 10000,
      totalExchangeValue: 10000,
      amountPaid: 0,
      returnLineItems: const [],
      exchangeItems: const [],
      shopDiscount: 0,
      invoiceNumber: 'INV-001',
      change: 0,
      deficit: 0,
      underpaid: 0,
      paymentMethod: PaymentMethod.Cash,
      transactionId: 't-1',
      member: member,
    );
  }

  test('prints the member name when a member is attached', () async {
    final returnObj = buildReturn(
      member: Member(
        id: 'm-1',
        name: 'Budi Santoso',
        address: '-',
        phone: '-',
        createdAt: '2026-01-01',
        birthDate: '1990-01-01',
      ),
    );

    final bytes = await returnTicket(returnObj);
    final text = latin1.decode(bytes, allowInvalid: true);

    expect(text.contains('Member: Budi Santoso'), isTrue);
  });

  test('prints "Non Member" when no member is attached', () async {
    final returnObj = buildReturn(member: null);

    final bytes = await returnTicket(returnObj);
    final text = latin1.decode(bytes, allowInvalid: true);

    expect(text.contains('Member: Non Member'), isTrue);
  });
}
```

- [ ] **Step 2: Run the test to verify it fails**

Run: `flutter test test/core/utils/bluetooth_printer/return_ticket_test.dart`
Expected: both tests FAIL — the generated bytes don't contain a `"Member:"` line yet.

- [ ] **Step 3: Print the member line**

Edit `lib/core/utils/bluetooth_printer/return_ticket.dart` — insert between the
invoice/date row and the horizontal rule (currently lines 42-45):

```dart
  //Invoice Number And Timestamp
  bytes += generator.row([
    PosColumn(
      text: returnObj.invoiceNumber,
      width: 6,
      styles: PosStyles(align: PosAlign.left),
    ),
    PosColumn(
      text: formatDateTime(returnObj.date),
      width: 6,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //Member
  bytes += generator.text(
    "Member: ${returnObj.member?.name ?? "Non Member"}",
    styles: PosStyles(align: PosAlign.left),
  );

  //horizontal line
  bytes += generator.hr();
```

- [ ] **Step 4: Run the test to verify it passes**

Run: `flutter test test/core/utils/bluetooth_printer/return_ticket_test.dart`
Expected: both tests PASS.

- [ ] **Step 5: Commit**

```bash
git add lib/core/utils/bluetooth_printer/return_ticket.dart test/core/utils/bluetooth_printer/return_ticket_test.dart
git commit -m "feat: print member name on refund tickets"
```
