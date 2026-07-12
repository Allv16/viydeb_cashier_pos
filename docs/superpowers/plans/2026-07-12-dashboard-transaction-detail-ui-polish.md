# Dashboard + Transaction Detail UI Polish Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Replace the per-stat colored icon boxes on the dashboard and transaction detail
pages with a calmer, icon-free typography-led treatment, and re-style the transaction
detail page's transaction/return overview cards as on-screen receipt slips that mirror
the printed ledger.

**Architecture:** Two independent widget families, both pure presentation (no new data,
no provider changes). `StatItem`/`StatRow` replace `OverviewItem`/`DashboardIcon` on the
dashboard. `ReceiptCard` + supporting pieces (`ReceiptDashedDivider`, `ReceiptItemRow`,
`ReceiptSummaryRow`) compose into `TransactionReceiptCard` and `ReturnReceiptCard`,
which replace the transaction detail page's stat-row+table cards. Every new widget is a
plain `StatelessWidget` taking primitive/domain-model params — no Riverpod dependency —
so each is independently widget-testable without `ProviderScope`.

**Tech Stack:** Flutter (SDK `^3.9.2`), `flutter_test`, existing `shimmer` package for
loading states. No new dependencies.

## Global Constraints

- No new pub dependencies. The receipt cards' monospace look uses Flutter's built-in
  generic `monospace` font-family fallback, not a bundled font asset.
- No hardcoded hex colors beyond what's already in `AppColors` (see
  `lib/core/constant/app_color.dart`) or `Theme.of(context).colorScheme`/`primaryColor`.
- UI strings are Indonesian, matching the rest of the app.
- Every new reusable widget gets a `flutter_test` widget test in the mirrored
  `test/features/...` path, following the existing convention in
  `test/features/return/presentation/components/product_item_test.dart` (plain
  `MaterialApp`/`Scaffold` wrap, no `ProviderScope` unless the widget under test reads a
  provider itself).
- Page-level composition edits (`overview_list.dart`, `overview_list2.dart`,
  `transaction_detail_page.dart`) are verified via `flutter analyze` plus manual
  check on an emulator/tablet — these are `ConsumerWidget`s wired to live API-backed
  providers, and per the design spec's testing section, full-page provider-mocked tests
  are not required; the underlying reusable widgets already carry the logic-bearing
  tests.
- Run `flutter analyze` after every task that touches app code (not test-only tasks) and
  confirm it's clean before committing.

---

## File Structure

**New files:**
- `lib/features/dashboard/presentation/components/stat_item.dart` — `StatVariant` enum
  + `StatItem` widget (Task 1)
- `lib/features/dashboard/presentation/components/stat_row.dart` — `StatRow` layout
  wrapper (Task 2)
- `lib/features/dashboard/presentation/components/stat_item_shimmer.dart` —
  `StatItemShimmer` loading placeholder (Task 3)
- `lib/features/transaction/presentation/components/receipt/receipt_card.dart` —
  `ReceiptCard` shell + `ScallopedEdgePainter` (Task 7)
- `lib/features/transaction/presentation/components/receipt/receipt_dashed_divider.dart`
  — `ReceiptDashedDivider` + `DashedLinePainter` (Task 8)
- `lib/features/transaction/presentation/components/receipt/receipt_item_row.dart` —
  `ReceiptItemRow` (Task 9)
- `lib/features/transaction/presentation/components/receipt/receipt_summary_row.dart` —
  `ReceiptRowVariant` enum + `ReceiptSummaryRow` (Task 10)
- `lib/features/transaction/presentation/components/transaction_receipt_card.dart` —
  `TransactionReceiptCard` (Task 11)
- `lib/features/transaction/presentation/components/return_receipt_card.dart` —
  `ReturnReceiptCard` (Task 12)
- Matching test files under `test/features/dashboard/presentation/components/` and
  `test/features/transaction/presentation/components/(receipt/)`.

**Modified files:**
- `lib/features/dashboard/presentation/components/overview_list.dart` (Task 4)
- `lib/features/dashboard/presentation/components/overview_list2.dart` (Task 5)
- `lib/features/transaction/presentation/transaction_detail_page.dart` (Task 13)

**Deleted files:**
- `lib/features/dashboard/presentation/components/overview_item.dart` (Task 6)
- `lib/features/dashboard/presentation/components/dashboard_icon.dart` (Task 6)
- `lib/features/dashboard/presentation/components/overview_item_shimmer.dart` (Task 6)
- `lib/features/transaction/presentation/components/transaction_detail_overview_card.dart`
  (Task 14)
- `lib/features/transaction/presentation/components/transaction_detail_table.dart`
  (Task 14)
- `lib/features/transaction/presentation/components/return_overview_card.dart`
  (Task 14)
- `lib/features/transaction/presentation/components/return_detail_card.dart` (Task 14)
- `lib/features/transaction/presentation/components/transaction_detail_list_item.dart`
  (Task 14) — dead code found during investigation: this widget is not referenced
  anywhere in the app, only by its own file.
- `lib/features/dashboard/presentation/components/label.dart` (Task 14) — the `Label`
  chip is currently only used by `transaction_detail_page.dart`'s "Diretur" indicator,
  which Task 13 removes (the presence of the new `ReturnReceiptCard` itself is now the
  signal that a transaction was returned, making the separate chip redundant).

---

## Task 1: `StatItem` widget

**Files:**
- Create: `lib/features/dashboard/presentation/components/stat_item.dart`
- Test: `test/features/dashboard/presentation/components/stat_item_test.dart`

**Interfaces:**
- Produces: `enum StatVariant { hero, normal, negative }` and
  `StatItem({Key? key, required String value, required String label, StatVariant variant = StatVariant.normal})`
  — consumed by Task 2 (`StatRow`) and Tasks 4/5 (dashboard cards).

- [ ] **Step 1: Write the failing test**

```dart
// test/features/dashboard/presentation/components/stat_item_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/stat_item.dart';

void main() {
  const primary = Colors.blue;
  Widget wrap(Widget child) {
    return MaterialApp(
      theme: ThemeData(colorScheme: const ColorScheme.light(primary: primary)),
      home: Scaffold(body: child),
    );
  }

  testWidgets('renders the value and an uppercased label', (tester) async {
    await tester.pumpWidget(
      wrap(const StatItem(value: 'Rp 12.450.000', label: 'Pendapatan total')),
    );

    expect(find.text('Rp 12.450.000'), findsOneWidget);
    expect(find.text('PENDAPATAN TOTAL'), findsOneWidget);
  });

  testWidgets('hero variant colors the value with the theme primary color', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const StatItem(
          value: 'Rp 12.450.000',
          label: 'Pendapatan Total',
          variant: StatVariant.hero,
        ),
      ),
    );

    final text = tester.widget<Text>(find.text('Rp 12.450.000'));
    expect(text.style!.color, primary);
  });

  testWidgets('negative variant colors the value with AppColors.errorSurface', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const StatItem(
          value: 'Rp 850.000',
          label: 'Diskon Total',
          variant: StatVariant.negative,
        ),
      ),
    );

    final text = tester.widget<Text>(find.text('Rp 850.000'));
    expect(text.style!.color, AppColors.errorSurface);
  });

  testWidgets('normal variant does not use the primary or error color', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(const StatItem(value: '87', label: 'Transaksi')),
    );

    final text = tester.widget<Text>(find.text('87'));
    expect(text.style!.color, isNot(primary));
    expect(text.style!.color, isNot(AppColors.errorSurface));
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/features/dashboard/presentation/components/stat_item_test.dart`
Expected: FAIL — `stat_item.dart` does not exist (import error).

- [ ] **Step 3: Write minimal implementation**

```dart
// lib/features/dashboard/presentation/components/stat_item.dart
import 'package:flutter/material.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/core/constant/font_size.dart';

enum StatVariant { hero, normal, negative }

class StatItem extends StatelessWidget {
  final String value;
  final String label;
  final StatVariant variant;

  const StatItem({
    super.key,
    required this.value,
    required this.label,
    this.variant = StatVariant.normal,
  });

  Color _valueColor(BuildContext context) {
    switch (variant) {
      case StatVariant.hero:
        return Theme.of(context).primaryColor;
      case StatVariant.negative:
        return AppColors.errorSurface;
      case StatVariant.normal:
        return Theme.of(context).colorScheme.onSurface;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: TextStyle(
            color: _valueColor(context),
            fontSize: variant == StatVariant.hero
                ? FontSize.TEXT_LARGE
                : FontSize.TEXT_DEFAULT,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label.toUpperCase(),
          style: TextStyle(
            color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
            fontSize: FontSize.TEXT_2XS,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.4,
          ),
        ),
      ],
    );
  }
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/features/dashboard/presentation/components/stat_item_test.dart`
Expected: PASS (4 tests)

- [ ] **Step 5: Commit**

```bash
git add lib/features/dashboard/presentation/components/stat_item.dart test/features/dashboard/presentation/components/stat_item_test.dart
git commit -m "feat: add StatItem widget for icon-free dashboard stats"
```

---

## Task 2: `StatRow` layout wrapper

**Files:**
- Create: `lib/features/dashboard/presentation/components/stat_row.dart`
- Test: `test/features/dashboard/presentation/components/stat_row_test.dart`

**Interfaces:**
- Consumes: `StatItem` from Task 1.
- Produces: `StatRow({Key? key, required List<StatItem> items})` — consumed by Tasks 4
  and 5.

- [ ] **Step 1: Write the failing test**

```dart
// test/features/dashboard/presentation/components/stat_row_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/stat_item.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/stat_row.dart';

void main() {
  Widget wrap(Widget child) {
    return MaterialApp(home: Scaffold(body: child));
  }

  testWidgets('renders every StatItem passed in', (tester) async {
    await tester.pumpWidget(
      wrap(
        const StatRow(
          items: [
            StatItem(value: 'Rp 12.450.000', label: 'Pendapatan Total'),
            StatItem(value: '87', label: 'Transaksi'),
            StatItem(value: '214', label: 'Barang Terjual'),
          ],
        ),
      ),
    );

    expect(find.text('Rp 12.450.000'), findsOneWidget);
    expect(find.text('87'), findsOneWidget);
    expect(find.text('214'), findsOneWidget);
  });

  testWidgets('adds a left border divider to every item except the first', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const StatRow(
          items: [
            StatItem(value: 'A', label: 'a'),
            StatItem(value: 'B', label: 'b'),
            StatItem(value: 'C', label: 'c'),
          ],
        ),
      ),
    );

    final firstContainer = tester.widget<Container>(
      find.byKey(const ValueKey('stat-row-item-0')),
    );
    final secondContainer = tester.widget<Container>(
      find.byKey(const ValueKey('stat-row-item-1')),
    );

    expect(firstContainer.decoration, isNull);
    final secondDecoration = secondContainer.decoration as BoxDecoration;
    expect(secondDecoration.border, isNotNull);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/features/dashboard/presentation/components/stat_row_test.dart`
Expected: FAIL — `stat_row.dart` does not exist.

- [ ] **Step 3: Write minimal implementation**

```dart
// lib/features/dashboard/presentation/components/stat_row.dart
import 'package:flutter/material.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/stat_item.dart';

class StatRow extends StatelessWidget {
  final List<StatItem> items;

  const StatRow({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final dividerColor = Theme.of(context).colorScheme.surfaceContainerHighest;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < items.length; i++)
          Expanded(
            child: Container(
              key: ValueKey('stat-row-item-$i'),
              padding: EdgeInsets.only(
                left: i == 0 ? 0 : PaddingConstants.PADDING_DEFAULT,
              ),
              decoration: i == 0
                  ? null
                  : BoxDecoration(
                      border: Border(
                        left: BorderSide(color: dividerColor, width: .8),
                      ),
                    ),
              child: items[i],
            ),
          ),
      ],
    );
  }
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/features/dashboard/presentation/components/stat_row_test.dart`
Expected: PASS (2 tests)

- [ ] **Step 5: Commit**

```bash
git add lib/features/dashboard/presentation/components/stat_row.dart test/features/dashboard/presentation/components/stat_row_test.dart
git commit -m "feat: add StatRow layout wrapper for StatItem dividers"
```

---

## Task 3: `StatItemShimmer` loading widget

**Files:**
- Create: `lib/features/dashboard/presentation/components/stat_item_shimmer.dart`
- Test: `test/features/dashboard/presentation/components/stat_item_shimmer_test.dart`

**Interfaces:**
- Produces: `StatItemShimmer({Key? key, required double valueWidth, required double labelWidth})`
  — consumed by Tasks 4 and 5 as the loading-state replacement for `OverviewItemShimmer`.

- [ ] **Step 1: Write the failing test**

```dart
// test/features/dashboard/presentation/components/stat_item_shimmer_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/stat_item_shimmer.dart';

void main() {
  testWidgets('renders exactly two placeholder bars and no icon container', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: StatItemShimmer(valueWidth: 100, labelWidth: 60),
        ),
      ),
    );

    expect(find.byType(Container), findsNWidgets(2));
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/features/dashboard/presentation/components/stat_item_shimmer_test.dart`
Expected: FAIL — `stat_item_shimmer.dart` does not exist.

- [ ] **Step 3: Write minimal implementation**

```dart
// lib/features/dashboard/presentation/components/stat_item_shimmer.dart
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:viydeb_cashier_pos/core/constant/radius_constant.dart';

class StatItemShimmer extends StatelessWidget {
  final double valueWidth;
  final double labelWidth;

  const StatItemShimmer({
    super.key,
    required this.valueWidth,
    required this.labelWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.black12,
      highlightColor: Colors.black12.withOpacity(0.23),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 18,
            width: valueWidth,
            decoration: BoxDecoration(
              color: Theme.of(context).canvasColor.withOpacity(.5),
              borderRadius: BorderRadius.circular(RadiusConstants.RADIUS_2XS),
            ),
          ),
          const SizedBox(height: 6),
          Container(
            height: 8,
            width: labelWidth,
            decoration: BoxDecoration(
              color: Theme.of(context).canvasColor.withOpacity(.5),
              borderRadius: BorderRadius.circular(RadiusConstants.RADIUS_2XS),
            ),
          ),
        ],
      ),
    );
  }
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/features/dashboard/presentation/components/stat_item_shimmer_test.dart`
Expected: PASS (1 test)

- [ ] **Step 5: Commit**

```bash
git add lib/features/dashboard/presentation/components/stat_item_shimmer.dart test/features/dashboard/presentation/components/stat_item_shimmer_test.dart
git commit -m "feat: add StatItemShimmer icon-free loading placeholder"
```

---

## Task 4: Migrate `overview_list.dart` to `StatRow`/`StatItem`

**Files:**
- Modify: `lib/features/dashboard/presentation/components/overview_list.dart`

**Interfaces:**
- Consumes: `StatItem`, `StatVariant` (Task 1), `StatRow` (Task 2), `StatItemShimmer`
  (Task 3).

- [ ] **Step 1: Replace the Transaksi card's icon row with a `StatRow`**

In `lib/features/dashboard/presentation/components/overview_list.dart`, replace the
imports:

```dart
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/overview_item.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/overview_item_shimmer.dart';
```

with:

```dart
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/stat_item.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/stat_item_shimmer.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/stat_row.dart';
```

Replace the Transaksi card's `fetchDashboardSummaryAsync.when(...)` block (the one
building `Row(children: [OverviewItem(...) x4])`) with:

```dart
fetchDashboardSummaryAsync.when(
  data: (dashboardSummary) => StatRow(
    items: [
      StatItem(
        value: formartToRupiahWithSpaces(
          dashboardSummary.data.transactionSummary.totalSales,
        ),
        label: "Pendapatan Total",
        variant: StatVariant.hero,
      ),
      StatItem(
        value: formartToRupiahWithSpaces(
          dashboardSummary.data.transactionSummary.totalDiscount,
        ),
        label: "Diskon Total",
        variant: StatVariant.negative,
      ),
      StatItem(
        value: dashboardSummary.data.transactionSummary.transactionCount
            .toString(),
        label: "Transaksi",
      ),
      StatItem(
        value: dashboardSummary.data.transactionSummary.itemSold.toString(),
        label: "Barang Terjual",
      ),
    ],
  ),
  loading: () => Row(
    children: [
      Expanded(child: StatItemShimmer(valueWidth: 100, labelWidth: 90)),
      Expanded(child: StatItemShimmer(valueWidth: 40, labelWidth: 54)),
      Expanded(child: StatItemShimmer(valueWidth: 40, labelWidth: 82)),
    ],
  ),
  error: (error, stackTrace) =>
      Row(children: [Expanded(child: Text("Error: $error"))]),
),
```

- [ ] **Step 2: Replace the Pengeluaran card's icon row with a `StatRow`**

Replace that card's `fetchDashboardSummaryAsync.when(...)` block with:

```dart
fetchDashboardSummaryAsync.when(
  data: (response) => StatRow(
    items: [
      StatItem(
        value: formartToRupiahWithSpaces(
          response.data.expenseSummary.totalExpense,
        ),
        label: "Pengeluaran Total",
        variant: StatVariant.hero,
      ),
      StatItem(
        value: response.data.expenseSummary.expenseCount.toString(),
        label: "Pengeluaran",
      ),
    ],
  ),
  loading: () => Row(
    children: [
      Expanded(child: StatItemShimmer(valueWidth: 100, labelWidth: 100)),
      Expanded(child: StatItemShimmer(valueWidth: 40, labelWidth: 72)),
    ],
  ),
  error: (error, stackTrace) =>
      Row(children: [Expanded(child: Text("Error: $error"))]),
),
```

- [ ] **Step 3: Run static analysis**

Run: `flutter analyze lib/features/dashboard/presentation/components/overview_list.dart`
Expected: `No issues found!`

- [ ] **Step 4: Manual check**

Run the app (`flutter run --dart-define-from-file=.env`), open the dashboard, and
confirm the Transaksi and Pengeluaran cards render with no icon boxes: Pendapatan Total
and Pengeluaran Total in teal, Diskon Total in muted red, the rest in default text
color, separated by thin vertical rules.

- [ ] **Step 5: Commit**

```bash
git add lib/features/dashboard/presentation/components/overview_list.dart
git commit -m "refactor: migrate Transaksi/Pengeluaran cards to StatRow"
```

---

## Task 5: Migrate `overview_list2.dart` + icon-only reprint action

**Files:**
- Modify: `lib/features/dashboard/presentation/components/overview_list2.dart`

**Interfaces:**
- Consumes: `StatItem`, `StatVariant` (Task 1), `StatRow` (Task 2), `StatItemShimmer`
  (Task 3).

- [ ] **Step 1: Swap the import**

Replace:

```dart
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/overview_item.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/overview_item_shimmer.dart';
```

with:

```dart
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/stat_item.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/stat_item_shimmer.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/stat_row.dart';
```

- [ ] **Step 2: Replace the Kas Bersih card's stat**

Replace the Kas Bersih card's `fetchDashboardSummaryAsync.when(...)` block with:

```dart
fetchDashboardSummaryAsync.when(
  data: (response) => StatRow(
    items: [
      StatItem(
        value: formartToRupiahWithSpaces(response.data.netIncomeByCash),
        label: "Kas Bersih",
        variant: StatVariant.hero,
      ),
    ],
  ),
  loading: () => StatItemShimmer(valueWidth: 100, labelWidth: 50),
  error: (error, stackTrace) => Text(
    "Error: $error",
    style: Theme.of(context).textTheme.bodyMedium,
  ),
),
```

- [ ] **Step 3: Restyle the "Transaksi Terakhir" print button to an icon-only quick action**

Replace:

```dart
OutlinedButton.icon(
  style: OutlinedButton.styleFrom(
    side: BorderSide(
      color: Theme.of(
        context,
      ).primaryColor,
    ),
  ),
  label: bodySmallText("Print"),
  onPressed: () => ref
      .read(
        printerNotifierProvider.notifier,
      )
      .printReceipt(response.data!),
  icon: Icon(
    Icons.print_outlined,
    size: 20,
  ),
),
```

with:

```dart
IconButton(
  tooltip: "Cetak ulang struk",
  onPressed: () =>
      ref.read(printerNotifierProvider.notifier).printReceipt(response.data!),
  icon: Icon(Icons.print_outlined, size: 20),
  style: IconButton.styleFrom(
    side: BorderSide(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(RadiusConstants.RADIUS_XS),
    ),
  ),
),
```

Add the import for `RadiusConstants` if not already present:

```dart
import 'package:viydeb_cashier_pos/core/constant/radius_constant.dart';
```

- [ ] **Step 4: Replace the "Transaksi Terakhir" stat row**

Replace the `Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [OverviewItem(...) x3])`
block (Total Belanja, Item, Kembalian) with:

```dart
StatRow(
  items: [
    StatItem(
      value: formartToRupiahWithSpaces(response.data!.totalAmount),
      label: "Total Belanja",
      variant: StatVariant.hero,
    ),
    StatItem(
      value: response.data!.lineItems.length.toString(),
      label: "Item",
    ),
    StatItem(
      value: formartToRupiahWithSpaces(response.data!.change),
      label: "Kembalian",
      variant: StatVariant.negative,
    ),
  ],
),
```

- [ ] **Step 5: Update the "Transaksi Terakhir" loading shimmer**

Replace the shimmer `Row` inside `_lastTransactionLoadingState()` (the one with three
`OverviewItemShimmer`s) with:

```dart
Row(
  children: [
    Expanded(child: StatItemShimmer(valueWidth: 110, labelWidth: 60)),
    Expanded(child: StatItemShimmer(valueWidth: 32, labelWidth: 54)),
    Expanded(child: StatItemShimmer(valueWidth: 76, labelWidth: 60)),
  ],
),
```

- [ ] **Step 6: Replace the "Daftar Retur" summary stat row**

Replace the `Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [OverviewItem(...) x3])`
block (Total Kekurangan, Total Diskon, Retur count) with:

```dart
StatRow(
  items: [
    StatItem(
      value: formartToRupiahWithSpaces(
        summary.data.returnSummary.totalUnderpaid,
      ),
      label: "Total Kekurangan",
      variant: StatVariant.hero,
    ),
    StatItem(
      value: formartToRupiahWithSpaces(
        summary.data.returnSummary.totalDiscount,
      ),
      label: "Total Diskon",
      variant: StatVariant.negative,
    ),
    StatItem(
      value: summary.data.returnSummary.returnCount.toString(),
      label: "Retur",
    ),
  ],
),
```

- [ ] **Step 7: Update the "Daftar Retur" loading shimmer**

Replace the `Row` inside `_returnLoadingState()` (the one with two `OverviewItemShimmer`s)
with:

```dart
Row(
  children: [
    Expanded(child: StatItemShimmer(valueWidth: 90, labelWidth: 100)),
    Expanded(child: StatItemShimmer(valueWidth: 30, labelWidth: 50)),
  ],
),
```

- [ ] **Step 8: Run static analysis**

Run: `flutter analyze lib/features/dashboard/presentation/components/overview_list2.dart`
Expected: `No issues found!`

- [ ] **Step 9: Manual check**

Run the app, open the dashboard, and confirm: Kas Bersih, Transaksi Terakhir, and
Daftar Retur cards render without icon boxes; the last-transaction card's print action
is now an icon-only button next to the title (with a "Cetak ulang struk" tooltip on
long-press/hover) instead of a labeled outlined button.

- [ ] **Step 10: Commit**

```bash
git add lib/features/dashboard/presentation/components/overview_list2.dart
git commit -m "refactor: migrate remaining dashboard cards to StatRow, restyle reprint action"
```

---

## Task 6: Delete unused `OverviewItem`/`DashboardIcon`/`OverviewItemShimmer`

**Files:**
- Delete: `lib/features/dashboard/presentation/components/overview_item.dart`
- Delete: `lib/features/dashboard/presentation/components/dashboard_icon.dart`
- Delete: `lib/features/dashboard/presentation/components/overview_item_shimmer.dart`

- [ ] **Step 1: Grep-verify no remaining references outside the files being deleted**

Run:
```bash
grep -rn "OverviewItem(\|DashboardIcon(\|OverviewItemShimmer(" lib/ \
  | grep -v "components/overview_item.dart" \
  | grep -v "components/dashboard_icon.dart" \
  | grep -v "components/overview_item_shimmer.dart"
```
Expected: no output. (`overview_item.dart` calling `DashboardIcon(...)` internally, and the
other two files' own definitions, are expected and filtered out above — Tasks 4 and 5
already replaced every call site in the rest of the app.)

- [ ] **Step 2: Delete the three files**

```bash
git rm lib/features/dashboard/presentation/components/overview_item.dart
git rm lib/features/dashboard/presentation/components/dashboard_icon.dart
git rm lib/features/dashboard/presentation/components/overview_item_shimmer.dart
```

- [ ] **Step 3: Run static analysis**

Run: `flutter analyze`
Expected: `No issues found!` (confirms no dangling imports anywhere in the app)

- [ ] **Step 4: Run the full test suite**

Run: `flutter test`
Expected: all tests PASS

- [ ] **Step 5: Commit**

```bash
git commit -m "chore: remove OverviewItem/DashboardIcon/OverviewItemShimmer, superseded by StatItem"
```

---

## Task 7: `ReceiptCard` shell + `ScallopedEdgePainter`

**Files:**
- Create: `lib/features/transaction/presentation/components/receipt/receipt_card.dart`
- Test: `test/features/transaction/presentation/components/receipt/receipt_card_test.dart`

**Interfaces:**
- Produces: `ReceiptCard({Key? key, required Widget child})` and
  `ScallopedEdgePainter({required Color color, double radius = 6, bool centerAtBottom = false})`
  — consumed by Tasks 11 and 12.

- [ ] **Step 1: Write the failing test**

```dart
// test/features/transaction/presentation/components/receipt/receipt_card_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_card.dart';

void main() {
  testWidgets('renders its child inside a white receipt surface', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: ReceiptCard(child: Text('slip content'))),
      ),
    );

    expect(find.text('slip content'), findsOneWidget);
    final container = tester.widget<Container>(
      find.ancestor(
        of: find.text('slip content'),
        matching: find.byType(Container),
      ),
    );
    expect(container.color, AppColors.white);
  });

  testWidgets('paints a scalloped edge above and below the card', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: ReceiptCard(child: Text('slip content'))),
      ),
    );

    final painters = tester
        .widgetList<CustomPaint>(find.byType(CustomPaint))
        .map((w) => w.painter)
        .whereType<ScallopedEdgePainter>()
        .toList();

    expect(painters, hasLength(2));
    expect(painters.where((p) => p.centerAtBottom).length, 1);
    expect(painters.where((p) => !p.centerAtBottom).length, 1);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/features/transaction/presentation/components/receipt/receipt_card_test.dart`
Expected: FAIL — `receipt_card.dart` does not exist.

- [ ] **Step 3: Write minimal implementation**

```dart
// lib/features/transaction/presentation/components/receipt/receipt_card.dart
import 'package:flutter/material.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';

class ReceiptCard extends StatelessWidget {
  final Widget child;
  static const double _notchRadius = 6;

  const ReceiptCard({super.key, required this.child});

  Widget _notchStrip(Color color, {required bool centerAtBottom}) {
    return ClipRect(
      child: SizedBox(
        height: _notchRadius,
        width: double.infinity,
        child: CustomPaint(
          painter: ScallopedEdgePainter(
            color: color,
            radius: _notchRadius,
            centerAtBottom: centerAtBottom,
          ),
          size: Size.infinite,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final notchColor = Theme.of(context).scaffoldBackgroundColor;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _notchStrip(notchColor, centerAtBottom: false),
        Container(
          width: double.infinity,
          color: AppColors.white,
          padding: const EdgeInsets.symmetric(
            horizontal: PaddingConstants.PADDING_LARGE,
            vertical: PaddingConstants.PADDING_DEFAULT,
          ),
          child: child,
        ),
        _notchStrip(notchColor, centerAtBottom: true),
      ],
    );
  }
}

class ScallopedEdgePainter extends CustomPainter {
  final Color color;
  final double radius;
  final bool centerAtBottom;

  const ScallopedEdgePainter({
    required this.color,
    this.radius = 6,
    this.centerAtBottom = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final centerY = centerAtBottom ? size.height : 0.0;
    final count = (size.width / (radius * 2)).ceil() + 1;
    for (var i = 0; i < count; i++) {
      final cx = radius + i * radius * 2;
      canvas.drawCircle(Offset(cx, centerY), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant ScallopedEdgePainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.radius != radius ||
        oldDelegate.centerAtBottom != centerAtBottom;
  }
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/features/transaction/presentation/components/receipt/receipt_card_test.dart`
Expected: PASS (2 tests)

- [ ] **Step 5: Commit**

```bash
git add lib/features/transaction/presentation/components/receipt/receipt_card.dart test/features/transaction/presentation/components/receipt/receipt_card_test.dart
git commit -m "feat: add ReceiptCard shell with scalloped-edge painter"
```

---

## Task 8: `ReceiptDashedDivider`

**Files:**
- Create: `lib/features/transaction/presentation/components/receipt/receipt_dashed_divider.dart`
- Test: `test/features/transaction/presentation/components/receipt/receipt_dashed_divider_test.dart`

**Interfaces:**
- Produces: `ReceiptDashedDivider({Key? key, Color? color})` — consumed by Tasks 11 and
  12.

- [ ] **Step 1: Write the failing test**

```dart
// test/features/transaction/presentation/components/receipt/receipt_dashed_divider_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_dashed_divider.dart';

void main() {
  testWidgets('defaults to the theme outlineVariant color', (tester) async {
    const outlineVariant = Colors.pink;
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(
          colorScheme: const ColorScheme.light(outlineVariant: outlineVariant),
        ),
        home: const Scaffold(body: ReceiptDashedDivider()),
      ),
    );

    final painter =
        tester.widget<CustomPaint>(find.byType(CustomPaint)).painter
            as DashedLinePainter;
    expect(painter.color, outlineVariant);
  });

  testWidgets('uses an explicit color override when provided', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: ReceiptDashedDivider(color: Colors.orange)),
      ),
    );

    final painter =
        tester.widget<CustomPaint>(find.byType(CustomPaint)).painter
            as DashedLinePainter;
    expect(painter.color, Colors.orange);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/features/transaction/presentation/components/receipt/receipt_dashed_divider_test.dart`
Expected: FAIL — `receipt_dashed_divider.dart` does not exist.

- [ ] **Step 3: Write minimal implementation**

```dart
// lib/features/transaction/presentation/components/receipt/receipt_dashed_divider.dart
import 'package:flutter/material.dart';

class ReceiptDashedDivider extends StatelessWidget {
  final Color? color;

  const ReceiptDashedDivider({super.key, this.color});

  @override
  Widget build(BuildContext context) {
    final dashColor = color ?? Theme.of(context).colorScheme.outlineVariant;
    return SizedBox(
      height: 1,
      width: double.infinity,
      child: CustomPaint(
        painter: DashedLinePainter(color: dashColor),
        size: Size.infinite,
      ),
    );
  }
}

class DashedLinePainter extends CustomPainter {
  final Color color;
  final double dashWidth;
  final double dashGap;

  const DashedLinePainter({
    required this.color,
    this.dashWidth = 5,
    this.dashGap = 4,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;
    double startX = 0;
    while (startX < size.width) {
      canvas.drawLine(Offset(startX, 0), Offset(startX + dashWidth, 0), paint);
      startX += dashWidth + dashGap;
    }
  }

  @override
  bool shouldRepaint(covariant DashedLinePainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.dashWidth != dashWidth ||
        oldDelegate.dashGap != dashGap;
  }
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/features/transaction/presentation/components/receipt/receipt_dashed_divider_test.dart`
Expected: PASS (2 tests)

- [ ] **Step 5: Commit**

```bash
git add lib/features/transaction/presentation/components/receipt/receipt_dashed_divider.dart test/features/transaction/presentation/components/receipt/receipt_dashed_divider_test.dart
git commit -m "feat: add ReceiptDashedDivider"
```

---

## Task 9: `ReceiptItemRow`

**Files:**
- Create: `lib/features/transaction/presentation/components/receipt/receipt_item_row.dart`
- Test: `test/features/transaction/presentation/components/receipt/receipt_item_row_test.dart`

**Interfaces:**
- Produces:
  `ReceiptItemRow({Key? key, required String name, required String sku, required String size, required int quantity, required double unitPrice, required double lineTotal})`
  — consumed by Tasks 11 and 12.

- [ ] **Step 1: Write the failing test**

```dart
// test/features/transaction/presentation/components/receipt/receipt_item_row_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_item_row.dart';

void main() {
  testWidgets('renders the product name and line total on the top line', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ReceiptItemRow(
            name: 'Kaos Polos Hitam',
            sku: 'SKU0123',
            size: 'L',
            quantity: 2,
            unitPrice: 75000,
            lineTotal: 150000,
          ),
        ),
      ),
    );

    expect(find.text('Kaos Polos Hitam'), findsOneWidget);
    expect(find.text('Rp 150.000'), findsOneWidget);
  });

  testWidgets('renders SKU, size, qty and unit price on the sub-line', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ReceiptItemRow(
            name: 'Kaos Polos Hitam',
            sku: 'SKU0123',
            size: 'L',
            quantity: 2,
            unitPrice: 75000,
            lineTotal: 150000,
          ),
        ),
      ),
    );

    expect(find.text('SKU0123 · L · 2 × Rp 75.000'), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/features/transaction/presentation/components/receipt/receipt_item_row_test.dart`
Expected: FAIL — `receipt_item_row.dart` does not exist.

- [ ] **Step 3: Write minimal implementation**

```dart
// lib/features/transaction/presentation/components/receipt/receipt_item_row.dart
import 'package:flutter/material.dart';
import 'package:viydeb_cashier_pos/core/constant/font_size.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';

class ReceiptItemRow extends StatelessWidget {
  final String name;
  final String sku;
  final String size;
  final int quantity;
  final double unitPrice;
  final double lineTotal;

  const ReceiptItemRow({
    super.key,
    required this.name,
    required this.sku,
    required this.size,
    required this.quantity,
    required this.unitPrice,
    required this.lineTotal,
  });

  @override
  Widget build(BuildContext context) {
    final mutedColor = Theme.of(context).colorScheme.secondary.withOpacity(.8);
    const monospace = TextStyle(fontFamily: 'monospace');
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  name,
                  style: monospace.copyWith(
                    fontSize: FontSize.TEXT_SMALL,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                formartToRupiahWithSpaces(lineTotal),
                style: monospace.copyWith(
                  fontSize: FontSize.TEXT_SMALL,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Text(
            '$sku · $size · $quantity × ${formartToRupiahWithSpaces(unitPrice)}',
            style: monospace.copyWith(
              fontSize: FontSize.TEXT_2XS,
              color: mutedColor,
            ),
          ),
        ],
      ),
    );
  }
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/features/transaction/presentation/components/receipt/receipt_item_row_test.dart`
Expected: PASS (2 tests)

- [ ] **Step 5: Commit**

```bash
git add lib/features/transaction/presentation/components/receipt/receipt_item_row.dart test/features/transaction/presentation/components/receipt/receipt_item_row_test.dart
git commit -m "feat: add ReceiptItemRow"
```

---

## Task 10: `ReceiptSummaryRow`

**Files:**
- Create: `lib/features/transaction/presentation/components/receipt/receipt_summary_row.dart`
- Test: `test/features/transaction/presentation/components/receipt/receipt_summary_row_test.dart`

**Interfaces:**
- Produces: `enum ReceiptRowVariant { hero, normal, negative, small }` and
  `ReceiptSummaryRow({Key? key, required String label, required double value, ReceiptRowVariant variant = ReceiptRowVariant.normal})`
  — consumed by Tasks 11 and 12.

- [ ] **Step 1: Write the failing test**

```dart
// test/features/transaction/presentation/components/receipt/receipt_summary_row_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_summary_row.dart';

void main() {
  const primary = Colors.blue;
  Widget wrap(Widget child) {
    return MaterialApp(
      theme: ThemeData(colorScheme: const ColorScheme.light(primary: primary)),
      home: Scaffold(body: child),
    );
  }

  testWidgets('renders the label and formatted value', (tester) async {
    await tester.pumpWidget(
      wrap(const ReceiptSummaryRow(label: 'Total', value: 344000)),
    );

    expect(find.text('Total'), findsOneWidget);
    expect(find.text('Rp 344.000'), findsOneWidget);
  });

  testWidgets('hero variant colors both label and value with primaryColor', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const ReceiptSummaryRow(
          label: 'Total',
          value: 344000,
          variant: ReceiptRowVariant.hero,
        ),
      ),
    );

    expect(tester.widget<Text>(find.text('Total')).style!.color, primary);
    expect(
      tester.widget<Text>(find.text('Rp 344.000')).style!.color,
      primary,
    );
  });

  testWidgets('negative variant colors both label and value with errorSurface', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const ReceiptSummaryRow(
          label: 'Kembalian',
          value: 56000,
          variant: ReceiptRowVariant.negative,
        ),
      ),
    );

    expect(
      tester.widget<Text>(find.text('Kembalian')).style!.color,
      AppColors.errorSurface,
    );
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/features/transaction/presentation/components/receipt/receipt_summary_row_test.dart`
Expected: FAIL — `receipt_summary_row.dart` does not exist.

- [ ] **Step 3: Write minimal implementation**

```dart
// lib/features/transaction/presentation/components/receipt/receipt_summary_row.dart
import 'package:flutter/material.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/core/constant/font_size.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';

enum ReceiptRowVariant { hero, normal, negative, small }

class ReceiptSummaryRow extends StatelessWidget {
  final String label;
  final double value;
  final ReceiptRowVariant variant;

  const ReceiptSummaryRow({
    super.key,
    required this.label,
    required this.value,
    this.variant = ReceiptRowVariant.normal,
  });

  Color _color(BuildContext context) {
    switch (variant) {
      case ReceiptRowVariant.hero:
        return Theme.of(context).primaryColor;
      case ReceiptRowVariant.negative:
        return AppColors.errorSurface;
      case ReceiptRowVariant.normal:
        return Theme.of(context).colorScheme.onSurface;
      case ReceiptRowVariant.small:
        return Theme.of(context).colorScheme.secondary.withOpacity(.8);
    }
  }

  double _fontSize() {
    switch (variant) {
      case ReceiptRowVariant.hero:
        return FontSize.TEXT_MEDIUM;
      case ReceiptRowVariant.small:
        return FontSize.TEXT_XS;
      case ReceiptRowVariant.normal:
      case ReceiptRowVariant.negative:
        return FontSize.TEXT_SMALL;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _color(context);
    final fontSize = _fontSize();
    final fontWeight =
        variant == ReceiptRowVariant.hero ? FontWeight.bold : FontWeight.normal;
    final style = TextStyle(
      fontFamily: 'monospace',
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(formartToRupiahWithSpaces(value), style: style),
        ],
      ),
    );
  }
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/features/transaction/presentation/components/receipt/receipt_summary_row_test.dart`
Expected: PASS (3 tests)

- [ ] **Step 5: Commit**

```bash
git add lib/features/transaction/presentation/components/receipt/receipt_summary_row.dart test/features/transaction/presentation/components/receipt/receipt_summary_row_test.dart
git commit -m "feat: add ReceiptSummaryRow"
```

---

## Task 11: `TransactionReceiptCard`

**Files:**
- Create: `lib/features/transaction/presentation/components/transaction_receipt_card.dart`
- Test: `test/features/transaction/presentation/components/transaction_receipt_card_test.dart`

**Interfaces:**
- Consumes: `ReceiptCard` (Task 7), `ReceiptDashedDivider` (Task 8), `ReceiptItemRow`
  (Task 9), `ReceiptSummaryRow`/`ReceiptRowVariant` (Task 10), `Reciept`
  (`lib/features/cashier/domain/reciept.dart`), `PaymentMethodLabel`
  (`lib/features/dashboard/presentation/components/payment_method_label.dart`).
- Produces:
  `TransactionReceiptCard({Key? key, required Reciept reciept, required VoidCallback onPrint, VoidCallback? onReturn})`
  — consumed by Task 13.

- [ ] **Step 1: Write the failing tests**

```dart
// test/features/transaction/presentation/components/transaction_receipt_card_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept_line_items.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/transaction_receipt_card.dart';

Reciept _reciept({
  double typedDiscount = 0,
  PaymentMethod paymentMethod = PaymentMethod.Cash,
}) {
  return Reciept(
    transactionId: 'trx-1',
    invoiceNumber: 'TRX20260712007',
    totalAmount: 344000,
    amountPaid: 400000,
    change: 56000,
    typedDiscount: typedDiscount,
    storeName: 'Pelangi Baby Shop',
    transactionDate: DateTime(2026, 7, 12, 10, 41),
    subTotal: 342000,
    lineItems: [
      RecieptLineItems(
        id: 'li-1',
        productSku: 'SKU0123',
        amount: 150000,
        quantity: 2,
        productName: 'Kaos Polos Hitam',
        priceAtPurchase: 75000,
        size: 'L',
      ),
    ],
    paymentMethod: paymentMethod,
    rounding: 2000,
  );
}

Widget wrap(Reciept reciept, {VoidCallback? onReturn}) {
  return MaterialApp(
    home: Scaffold(
      body: TransactionReceiptCard(
        reciept: reciept,
        onPrint: () {},
        onReturn: onReturn,
      ),
    ),
  );
}

void main() {
  testWidgets('hides Subtotal/Diskon when there is no discount', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_reciept(typedDiscount: 0)));

    expect(find.text('Subtotal'), findsNothing);
    expect(find.text('Diskon'), findsNothing);
  });

  testWidgets('shows Subtotal/Diskon when there is a discount', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_reciept(typedDiscount: 10000)));

    expect(find.text('Subtotal'), findsOneWidget);
    expect(find.text('Diskon'), findsOneWidget);
  });

  testWidgets('shows Kembalian for cash payments', (tester) async {
    await tester.pumpWidget(
      wrap(_reciept(paymentMethod: PaymentMethod.Cash)),
    );

    expect(find.text('Kembalian'), findsOneWidget);
  });

  testWidgets('hides Kembalian for non-cash payments', (tester) async {
    await tester.pumpWidget(
      wrap(_reciept(paymentMethod: PaymentMethod.Qris)),
    );

    expect(find.text('Kembalian'), findsNothing);
  });

  testWidgets('always shows the Total Awal, Pembulatan, Total and Bayar rows', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_reciept()));

    expect(find.text('Total Awal'), findsOneWidget);
    expect(find.text('Pembulatan'), findsOneWidget);
    expect(find.text('Total'), findsOneWidget);
    expect(find.text('Bayar'), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/features/transaction/presentation/components/transaction_receipt_card_test.dart`
Expected: FAIL — `transaction_receipt_card.dart` does not exist.

- [ ] **Step 3: Write minimal implementation**

```dart
// lib/features/transaction/presentation/components/transaction_receipt_card.dart
import 'package:flutter/material.dart';
import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/utils/date_utils.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/payment_method_label.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_card.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_dashed_divider.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_item_row.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_summary_row.dart';

class TransactionReceiptCard extends StatelessWidget {
  final Reciept reciept;
  final VoidCallback onPrint;
  final VoidCallback? onReturn;

  const TransactionReceiptCard({
    super.key,
    required this.reciept,
    required this.onPrint,
    this.onReturn,
  });

  @override
  Widget build(BuildContext context) {
    return ReceiptCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              titleMediumText(
                reciept.invoiceNumber,
                color: Theme.of(context).primaryColor,
              ),
              verticalMargin2XS(),
              bodySmallText(
                "${parseDateTimeToTimeOnly(reciept.transactionDate)} | ${formatDateTimeToEEEEddMMMMyyyy(reciept.transactionDate)}",
                color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
              ),
              verticalMarginXS(),
              PaymentMethodLabel(paymentMethod: reciept.paymentMethod),
            ],
          ),
          verticalMarginDefault(),
          const ReceiptDashedDivider(),
          verticalMarginDefault(),
          for (final lineItem in reciept.lineItems)
            ReceiptItemRow(
              name: lineItem.productDisplayName,
              sku: lineItem.productSku,
              size: lineItem.size,
              quantity: lineItem.quantity,
              unitPrice: lineItem.priceAtPurchase,
              lineTotal: lineItem.amount,
            ),
          verticalMarginDefault(),
          const ReceiptDashedDivider(),
          verticalMarginDefault(),
          if (reciept.typedDiscount > 0) ...[
            ReceiptSummaryRow(label: "Subtotal", value: reciept.subTotal),
            ReceiptSummaryRow(
              label: "Diskon",
              value: reciept.typedDiscount,
              variant: ReceiptRowVariant.negative,
            ),
          ],
          ReceiptSummaryRow(
            label: "Total Awal",
            value: reciept.totalAmount - reciept.rounding,
          ),
          ReceiptSummaryRow(label: "Pembulatan", value: reciept.rounding),
          ReceiptSummaryRow(
            label: "Total",
            value: reciept.totalAmount,
            variant: ReceiptRowVariant.hero,
          ),
          ReceiptSummaryRow(label: "Bayar", value: reciept.amountPaid),
          if (reciept.paymentMethod == PaymentMethod.Cash)
            ReceiptSummaryRow(
              label: "Kembalian",
              value: reciept.change,
              variant: ReceiptRowVariant.negative,
            ),
          verticalMarginDefault(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              OutlinedButton.icon(
                onPressed: onPrint,
                icon: const Icon(Icons.print_outlined),
                label: bodySmallText("Print Nota"),
              ),
              horizontalMarginDefault(),
              OutlinedButton.icon(
                onPressed: onReturn,
                icon: const Icon(Icons.autorenew_outlined),
                label: bodySmallText("Ajukan Pengembalian"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/features/transaction/presentation/components/transaction_receipt_card_test.dart`
Expected: PASS (5 tests)

- [ ] **Step 5: Commit**

```bash
git add lib/features/transaction/presentation/components/transaction_receipt_card.dart test/features/transaction/presentation/components/transaction_receipt_card_test.dart
git commit -m "feat: add TransactionReceiptCard mirroring the printed sale ledger"
```

---

## Task 12: `ReturnReceiptCard`

**Files:**
- Create: `lib/features/transaction/presentation/components/return_receipt_card.dart`
- Test: `test/features/transaction/presentation/components/return_receipt_card_test.dart`

**Interfaces:**
- Consumes: `ReceiptCard` (Task 7), `ReceiptDashedDivider` (Task 8), `ReceiptItemRow`
  (Task 9), `ReceiptSummaryRow`/`ReceiptRowVariant` (Task 10), `Return`
  (`lib/features/return/domain/return.dart`), `PaymentMethodLabel`.
- Produces:
  `ReturnReceiptCard({Key? key, required Return returnObj, required VoidCallback onPrint})`
  — consumed by Task 13.

- [ ] **Step 1: Write the failing tests**

```dart
// test/features/transaction/presentation/components/return_receipt_card_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/features/return/domain/exchange_item_confirmation.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return_line_item_confirmation.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/return_receipt_card.dart';

Return _returnObj({
  List<ReturnLineItemConfirmation> returnLineItems = const [],
  List<ExchangeItemConfirmation> exchangeItems = const [],
  double shopDiscount = 0,
  PaymentMethod paymentMethod = PaymentMethod.Cash,
}) {
  return Return(
    id: 'ret-1',
    date: DateTime(2026, 7, 12, 15, 18),
    totalReturnedValue: returnLineItems.fold(0, (sum, i) => sum + i.subTotal),
    totalExchangeValue: exchangeItems.fold(0, (sum, i) => sum + i.subTotal),
    amountPaid: 45000,
    returnLineItems: returnLineItems,
    exchangeItems: exchangeItems,
    shopDiscount: shopDiscount,
    invoiceNumber: 'TRX20260712007',
    change: 0,
    deficit: 12000,
    underpaid: 45000,
    rounding: 1000,
    paymentMethod: paymentMethod,
    transactionId: 'trx-1',
  );
}

ReturnLineItemConfirmation _returnLine({double subTotal = 75000}) {
  return ReturnLineItemConfirmation(
    productSku: 'SKU0123',
    productName: 'Kaos Polos Hitam',
    returnedQuantity: 1,
    priceAtPurchase: 75000,
    size: 'L',
    subTotal: subTotal,
  );
}

ExchangeItemConfirmation _exchangeLine({double subTotal = 135000}) {
  return ExchangeItemConfirmation(
    productSku: 'SKU0999',
    productName: 'Sepatu Sneakers Putih',
    quantity: 1,
    price: 135000,
    size: '42',
    subTotal: subTotal,
  );
}

Widget wrap(Return returnObj) {
  return MaterialApp(
    home: Scaffold(
      body: ReturnReceiptCard(returnObj: returnObj, onPrint: () {}),
    ),
  );
}

void main() {
  testWidgets('hides DIKEMBALIKAN when there are no returned items', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(_returnObj(exchangeItems: [_exchangeLine()])),
    );

    expect(find.text('DIKEMBALIKAN'), findsNothing);
    expect(find.text('DITUKAR'), findsOneWidget);
  });

  testWidgets('hides DITUKAR when there are no exchanged items', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_returnObj(returnLineItems: [_returnLine()])));

    expect(find.text('DITUKAR'), findsNothing);
    expect(find.text('DIKEMBALIKAN'), findsOneWidget);
  });

  testWidgets('hides Total Retur for a single returned item, shows for two', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_returnObj(returnLineItems: [_returnLine()])));
    expect(find.text('Total Retur'), findsNothing);

    await tester.pumpWidget(
      wrap(
        _returnObj(
          returnLineItems: [_returnLine(), _returnLine(subTotal: 15000)],
        ),
      ),
    );
    expect(find.text('Total Retur'), findsOneWidget);
  });

  testWidgets('hides Diskon when shopDiscount is 0, shows when positive', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_returnObj(shopDiscount: 0)));
    expect(find.text('Diskon'), findsNothing);

    await tester.pumpWidget(wrap(_returnObj(shopDiscount: 5000)));
    expect(find.text('Diskon'), findsOneWidget);
  });

  testWidgets('shows Kembalian only for cash payments', (tester) async {
    await tester.pumpWidget(wrap(_returnObj(paymentMethod: PaymentMethod.Cash)));
    expect(find.text('Kembalian'), findsOneWidget);

    await tester.pumpWidget(wrap(_returnObj(paymentMethod: PaymentMethod.Qris)));
    expect(find.text('Kembalian'), findsNothing);
  });

  testWidgets('always shows Selisih, Kekurangan Awal, Kekurangan and Bayar', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_returnObj()));

    expect(find.text('Selisih'), findsOneWidget);
    expect(find.text('Kekurangan Awal'), findsOneWidget);
    expect(find.text('Kekurangan'), findsOneWidget);
    expect(find.text('Bayar'), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/features/transaction/presentation/components/return_receipt_card_test.dart`
Expected: FAIL — `return_receipt_card.dart` does not exist.

- [ ] **Step 3: Write minimal implementation**

```dart
// lib/features/transaction/presentation/components/return_receipt_card.dart
import 'package:flutter/material.dart';
import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/core/utils/date_utils.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/payment_method_label.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_card.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_dashed_divider.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_item_row.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_summary_row.dart';

class ReturnReceiptCard extends StatelessWidget {
  final Return returnObj;
  final VoidCallback onPrint;

  const ReturnReceiptCard({
    super.key,
    required this.returnObj,
    required this.onPrint,
  });

  @override
  Widget build(BuildContext context) {
    return ReceiptCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              titleMediumText(
                "RETUR  ${returnObj.invoiceNumber}",
                color: Theme.of(context).primaryColor,
              ),
              verticalMargin2XS(),
              bodySmallText(
                "${parseDateTimeToTimeOnly(returnObj.date)} | ${formatDateTimeToEEEEddMMMMyyyy(returnObj.date)}",
                color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
              ),
              verticalMarginXS(),
              PaymentMethodLabel(paymentMethod: returnObj.paymentMethod),
            ],
          ),
          verticalMarginDefault(),
          const ReceiptDashedDivider(),
          verticalMarginDefault(),
          if (returnObj.returnLineItems.isNotEmpty) ...[
            labelMediumText("DIKEMBALIKAN", color: AppColors.kSecondary),
            verticalMarginXS(),
            for (final item in returnObj.returnLineItems)
              ReceiptItemRow(
                name: item.productDisplayName,
                sku: item.productSku,
                size: item.size ?? "-",
                quantity: item.returnedQuantity,
                unitPrice: item.priceAtPurchase,
                lineTotal: item.subTotal,
              ),
            if (returnObj.returnLineItems.length > 1)
              ReceiptSummaryRow(
                label: "Total Retur",
                value: returnObj.totalReturnedValue,
                variant: ReceiptRowVariant.small,
              ),
            verticalMarginDefault(),
          ],
          if (returnObj.exchangeItems.isNotEmpty) ...[
            labelMediumText("DITUKAR", color: AppColors.kSecondary),
            verticalMarginXS(),
            for (final item in returnObj.exchangeItems)
              ReceiptItemRow(
                name: item.productDisplayName,
                sku: item.productSku,
                size: item.size ?? "-",
                quantity: item.quantity,
                unitPrice: item.price,
                lineTotal: item.subTotal,
              ),
            if (returnObj.exchangeItems.length > 1)
              ReceiptSummaryRow(
                label: "Total Tukar",
                value: returnObj.totalExchangeValue,
                variant: ReceiptRowVariant.small,
              ),
            verticalMarginDefault(),
          ],
          const ReceiptDashedDivider(),
          verticalMarginDefault(),
          ReceiptSummaryRow(
            label: "Selisih",
            value: returnObj.deficit,
            variant: ReceiptRowVariant.negative,
          ),
          if (returnObj.shopDiscount > 0)
            ReceiptSummaryRow(
              label: "Diskon",
              value: returnObj.shopDiscount,
              variant: ReceiptRowVariant.negative,
            ),
          ReceiptSummaryRow(
            label: "Kekurangan Awal",
            value: returnObj.underpaid - returnObj.rounding,
          ),
          ReceiptSummaryRow(label: "Pembulatan", value: returnObj.rounding),
          ReceiptSummaryRow(
            label: "Kekurangan",
            value: returnObj.underpaid,
            variant: ReceiptRowVariant.hero,
          ),
          ReceiptSummaryRow(label: "Bayar", value: returnObj.amountPaid),
          if (returnObj.paymentMethod == PaymentMethod.Cash)
            ReceiptSummaryRow(
              label: "Kembalian",
              value: returnObj.change,
              variant: ReceiptRowVariant.negative,
            ),
          verticalMarginDefault(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              OutlinedButton.icon(
                onPressed: onPrint,
                icon: const Icon(Icons.print_outlined),
                label: bodySmallText("Print Retur"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/features/transaction/presentation/components/return_receipt_card_test.dart`
Expected: PASS (6 tests)

- [ ] **Step 5: Commit**

```bash
git add lib/features/transaction/presentation/components/return_receipt_card.dart test/features/transaction/presentation/components/return_receipt_card_test.dart
git commit -m "feat: add ReturnReceiptCard mirroring the printed return ledger"
```

---

## Task 13: Wire `transaction_detail_page.dart` to the new receipt cards

**Files:**
- Modify: `lib/features/transaction/presentation/transaction_detail_page.dart`

**Interfaces:**
- Consumes: `TransactionReceiptCard` (Task 11), `ReturnReceiptCard` (Task 12).

- [ ] **Step 1: Replace the page body**

Replace the full contents of
`lib/features/transaction/presentation/transaction_detail_page.dart` with:

```dart
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/common/widgets/shimmers/block_shimmer.dart';
import 'package:viydeb_cashier_pos/common/widgets/shimmers/text_shimmer.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/routing/app_router.dart';
import 'package:viydeb_cashier_pos/core/utils/states/error_state.dart';
import 'package:viydeb_cashier_pos/features/cashier/data/repository/transaction_repository.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/notifier/printer_notifier.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/return_receipt_card.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/transaction_receipt_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class TransactionDetailPage extends ConsumerWidget {
  final String transactionId;
  const TransactionDetailPage({super.key, required this.transactionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var fetchTransactionDetailAsync = ref.watch(
      getTransactionByIdProvider(transactionId: transactionId),
    );
    return ListView(
      padding: const EdgeInsets.symmetric(
        horizontal: PaddingConstants.PADDING_DEFAULT,
        vertical: PaddingConstants.PADDING_SMALL,
      ),
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        AppBar(
          backgroundColor: Colors.transparent,
          scrolledUnderElevation: 0,
          leading: IconButton(
            onPressed: () {
              context.pop();
            },
            icon: Icon(Icons.arrow_back, color: Theme.of(context).primaryColor),
          ),
        ),
        fetchTransactionDetailAsync.when(
          data: (transactionDetail) => Column(
            children: [
              TransactionReceiptCard(
                reciept: transactionDetail.reciept,
                onPrint: () => ref
                    .read(printerNotifierProvider.notifier)
                    .printReceipt(transactionDetail.reciept),
                onReturn: transactionDetail.reciept.returnData != null
                    ? null
                    : () => context.goNamed(
                        AppRouteEndpoint.returnItem.name,
                        extra: transactionDetail.reciept,
                      ),
              ),
              if (transactionDetail.reciept.returnData != null) ...[
                verticalMarginSmall(),
                ReturnReceiptCard(
                  returnObj: transactionDetail.reciept.returnData!,
                  onPrint: () => ref
                      .read(printerNotifierProvider.notifier)
                      .printReturnReceipt(transactionDetail.reciept.returnData!),
                ),
              ],
            ],
          ),
          loading: () => _loadingState(),
          error: (error, stackTrace) => ErrorState(
            error: error,
            onRetry: () => ref.invalidate(
              getTransactionByIdProvider(transactionId: transactionId),
            ),
          ),
        ),
      ],
    );
  }

  Widget _loadingState() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(PaddingConstants.PADDING_LARGE),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextShimmer(width: 160),
            verticalMargin2XS(),
            TextShimmer(width: 200, height: 14),
            verticalMarginDefault(),
            BlockShimmer(height: 1),
            verticalMarginDefault(),
            BlockShimmer(height: 20),
            verticalMargin2XS(),
            BlockShimmer(height: 20),
            verticalMargin2XS(),
            BlockShimmer(height: 20),
            verticalMarginDefault(),
            BlockShimmer(height: 1),
            verticalMarginDefault(),
            BlockShimmer(height: 20, width: 220),
            verticalMargin2XS(),
            BlockShimmer(height: 20, width: 220),
            verticalMargin2XS(),
            BlockShimmer(height: 24, width: 220),
          ],
        ),
      ),
    );
  }
}
```

This removes the old `_header`/`_headerLoadingState` methods (the invoice number, the
"Diretur" chip, and the standalone "Ajukan Pengembalian" button) since
`TransactionReceiptCard` now renders the invoice header and the return CTA itself, and
the presence of `ReturnReceiptCard` is the new signal that a transaction was returned.

- [ ] **Step 2: Run static analysis**

Run: `flutter analyze lib/features/transaction/presentation/transaction_detail_page.dart`
Expected: `No issues found!`

- [ ] **Step 3: Manual check**

Run the app, navigate to a transaction detail page for: (a) a plain sale with no
return, (b) a sale that has been returned, (c) a sale paid via QRIS/bank transfer.
Confirm the receipt card(s) render correctly, the "Ajukan Pengembalian" button is
disabled once a return exists, and Kembalian is hidden for the non-cash case.

- [ ] **Step 4: Commit**

```bash
git add lib/features/transaction/presentation/transaction_detail_page.dart
git commit -m "refactor: wire transaction detail page to the new receipt cards"
```

---

## Task 14: Delete superseded transaction detail components

**Files:**
- Delete: `lib/features/transaction/presentation/components/transaction_detail_overview_card.dart`
- Delete: `lib/features/transaction/presentation/components/transaction_detail_table.dart`
- Delete: `lib/features/transaction/presentation/components/return_overview_card.dart`
- Delete: `lib/features/transaction/presentation/components/return_detail_card.dart`
- Delete: `lib/features/transaction/presentation/components/transaction_detail_list_item.dart`
- Delete: `lib/features/dashboard/presentation/components/label.dart`

- [ ] **Step 1: Grep-verify no remaining references outside the files being deleted**

Run:
```bash
grep -rn "TransactionDetailCard(\|TransactionDetailTable(\|ReturnOverviewCard(\|ReturnDetailTable(\|TransactionDetailListItem(\|Label(" lib/ \
  | grep -v "components/transaction_detail_overview_card.dart" \
  | grep -v "components/transaction_detail_table.dart" \
  | grep -v "components/return_overview_card.dart" \
  | grep -v "components/return_detail_card.dart" \
  | grep -v "components/transaction_detail_list_item.dart" \
  | grep -v "components/label.dart"
```
Expected: no output. (Cross-references among the six files being deleted in this task —
e.g. `transaction_detail_overview_card.dart` calling `TransactionDetailTable(...)` — are
expected and filtered out above; Task 13 already removed the page's `Label(...)` usage.
If anything outside those six files still matches, stop and investigate before
deleting.)

- [ ] **Step 2: Delete the six files**

```bash
git rm lib/features/transaction/presentation/components/transaction_detail_overview_card.dart
git rm lib/features/transaction/presentation/components/transaction_detail_table.dart
git rm lib/features/transaction/presentation/components/return_overview_card.dart
git rm lib/features/transaction/presentation/components/return_detail_card.dart
git rm lib/features/transaction/presentation/components/transaction_detail_list_item.dart
git rm lib/features/dashboard/presentation/components/label.dart
```

- [ ] **Step 3: Run static analysis**

Run: `flutter analyze`
Expected: `No issues found!`

- [ ] **Step 4: Run the full test suite**

Run: `flutter test`
Expected: all tests PASS

- [ ] **Step 5: Commit**

```bash
git commit -m "chore: remove transaction detail components superseded by receipt cards"
```

---

## Self-Review Notes

- **Spec coverage:** Part 1 (dashboard stat rows) → Tasks 1–6. Part 2 (icon-only
  reprint quick action) → Task 5 Step 3. Part 3 (receipt-styled cards, both ledgers
  mirroring the print logic exactly, including every conditional row) → Tasks 7–13.
  Cleanup/dead-code removal → Tasks 6 and 14.
- **Type consistency:** `StatVariant` (Task 1) is reused as-is by Tasks 4 and 5.
  `ReceiptRowVariant` (Task 10) is reused as-is by Tasks 11 and 12.
  `TransactionReceiptCard`/`ReturnReceiptCard` constructor field names match exactly
  what Task 13 passes (`reciept`, `onPrint`, `onReturn` / `returnObj`, `onPrint`).
- **No placeholders:** every step above has complete, runnable code — no TBDs.
