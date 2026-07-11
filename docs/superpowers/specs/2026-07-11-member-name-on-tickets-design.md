# Member name on printed tickets

## Problem

Sale receipts and refund tickets printed from `viydeb_cashier_pos` don't show which
member (if any) was attached to the transaction, even though the cashier can already
attach a member at checkout via the "Find Member" flow. Cashiers and customers have no
printed record of member linkage.

## Scope

Three print surfaces, reducing to two code paths:

1. **Sale receipt** — printed at checkout (`payment_pane.dart`, `payment_modal.dart`) and
   reprinted from transaction history (`transaction_detail_page.dart`,
   `overview_List2.dart`). All of these pass a `Reciept` object into
   `recipetTicket()` (`lib/core/utils/bluetooth_printer/reciept_ticket.dart`) — the
   transaction-detail reprint fetches the *same* `Reciept` shape from
   `GET /api/transaction/{id}`, so fixing `Reciept` covers checkout and reprint alike.
2. **Refund ticket** — printed at return checkout (`return_payment_pane.dart`) and
   reprinted from history (`return_overview_card.dart`), both via a `Return` object into
   `returnTicket()` (`lib/core/utils/bluetooth_printer/return_ticket.dart`).

## Data source

Asymmetric between the two paths — this is the main reason the work isn't purely
client-side:

- **Receipt: no backend change needed.** `Api/DTOs/Transaction/RecieptModelDto.cs`
  already serializes `Member` (populated from `transaction.Member`) into the JSON
  returned for both checkout and transaction-detail reads. Flutter's `Reciept` domain
  model (`lib/features/cashier/domain/reciept.dart`) simply never mapped that field —
  `TransactionConfirmation` (`lib/features/cashier/domain/transaction_confirmation.dart`)
  already does the equivalent (`@JsonKey(name: 'member') Member? member`), so this is
  the same, proven pattern.
- **Refund: backend change required.** `Api/DTOs/ReturnDTOs/ReturnModelDto.cs` has no
  member field, and its `FromDomain` doesn't populate one. `Return` navigates to its
  originating `Transaction`, which optionally has a `Member` — the DTO just needs to
  expose it.

Member linkage is always optional (nullable end to end; "no member" is a normal,
common state — a walk-in sale).

## Changes

### Backend (`ViyDeb-POS`)

- `Api/DTOs/ReturnDTOs/ReturnModelDto.cs`: add `[JsonPropertyName("member")] public
  MemberModelDto? Member`, populated in `FromDomain` from
  `returnModel.Transaction.Member` (null-safe, same pattern as `RecieptModelDto`).

### Flutter (`viydeb_cashier_pos`)

- `lib/features/cashier/domain/reciept.dart`: add `@JsonKey(name: 'member') Member?
  member` field; regenerate `.freezed.dart`/`.g.dart`.
- `lib/features/return/domain/return.dart`: add `@JsonKey(name: 'member') Member?
  member` field; regenerate `.freezed.dart`/`.g.dart`.
- `lib/core/utils/bluetooth_printer/reciept_ticket.dart`: after the invoice
  number/date row and before the horizontal rule, print one line:
  `Member: <name>` where `<name>` is `reciept.member?.name ?? "Non Member"`.
- `lib/core/utils/bluetooth_printer/return_ticket.dart`: same line, same position
  (after invoice/date row, before the horizontal rule), using
  `returnObj.member?.name ?? "Non Member"`.

"Non Member" matches the existing wording `cashier_page.dart` already shows on-screen
when no member is attached to the in-progress cart, so the printed ticket stays
consistent with what the cashier saw.

## Out of scope

- No changes to the "Find Member" selection flow itself — this only surfaces
  already-selected member data on the printed output.
- No changes to `daily-report`/other ticket types — only receipt and refund tickets
  were requested.
