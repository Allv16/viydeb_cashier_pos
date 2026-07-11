# Receipt item-row redesign — design

## Context

The printed sale receipt (`recipetTicket` in
`lib/core/utils/bluetooth_printer/reciept_ticket.dart`) has a real formatting bug, not
just a cosmetic one. A sample print (`docs/reciept_110726_1.png`) shows a product code
split mid-token across two lines ("19" / "3") and a price truncated to `123.12` instead
of `123.120`.

**Root cause:** `formatProductString()` concatenates SKU, quantity, name, and price into
one manually-padded string (`code.padRight(7) + qty + name.padRight(13) + price`) and
prints it as a single full-width `PosColumn`. For `mm58` paper on `PosFontType.fontA`,
`flutter_esc_pos_utils` prints exactly **32 characters per line**
(`Generator._getMaxCharsPerLine`), and the current format totals exactly 32 with zero
margin. `Generator.row()` handles overflow by splitting at the raw character offset
(`encodedToPrint.sublist(maxCharactersNb)`) — not at a word boundary — and pushes the
remainder onto a recursively-printed next row. Because SKU, name, and price are all
packed into the *same* string, any overflow (a longer SKU, a longer formatted price)
shears off part of that combined string, which is what corrupted the SKU and clipped
the price digit in the sample.

A second, independent bug: the "price" passed into that combined string is
`lineItems.priceAtPurchase` (unit price), not `lineItems.amount` (the actual line
total = qty × unit price — confirmed by `transaction_detail_table.dart`, which shows
`priceAtPurchase` and `amount` in separate columns). Any sale with quantity > 1 prints
the wrong line amount today.

A third, minor bug: the store name is the hardcoded literal `"Pelangi Baby Shop"`
instead of `reciept.storeName`, which is already present on the `Reciept` domain model.

This design was scoped down through brainstorming to focus specifically on the item
row (product id/name/qty/price) and the bugs above. Everything else on the receipt
(header, payment/total block, footer) is explicitly unchanged.

## Scope

- `lib/core/utils/bluetooth_printer/reciept_ticket.dart` — sale receipt, primary target
- `lib/core/utils/bluetooth_printer/return_ticket.dart` — return receipt, shares the
  exact same duplicated `formatProductString()` and the same bug; fixed for
  consistency rather than leaving one of the two tickets broken
- New shared helper file: `lib/core/utils/bluetooth_printer/receipt_item_row.dart`
  — both tickets currently duplicate `formatProductString()` verbatim; since the
  replacement logic needs to emit generator bytes (not just a string), this is a
  natural point to de-duplicate into one shared function both files call
- `daily_report_ticket.dart` is unaffected — it has no item rows and no store name.

Out of scope (explicitly, per brainstorming): store address/phone, cashier name,
footer/thank-you message, payment/total block styling. The store-name fix only applies
to `reciept_ticket.dart` — `return_ticket.dart`'s `Return` domain model has no
`storeName` field today (would require a backend DTO change), so its header keeps the
hardcoded literal as a known follow-up, not part of this design.

## Decision 1: drop the SKU from the printed row

The product code is dropped from the customer-facing line item entirely. It frees the
full 32-character width for the product name, which is the more useful piece of
information to a customer. (This doesn't affect the return flow's own item matching —
`return_page.dart` looks up a transaction by invoice number via the API, not by manually
cross-referencing the SKU printed on paper. The `2026-07-11-daftar-barang-card-revamp`
spec keeps SKU visible in the in-app product list for a different reason, staff product
lookup — unaffected by this change. If anything, this fix removes the "mangled name"
problem that spec cites, since the printed name is no longer stripped/truncated.)

## Decision 2: item row layout — hybrid single/two-line

- **Quantity = 1:** one row, two columns — product name (left), line total (right),
  via a single `generator.row()` call (2 columns summing to 12, e.g. width 8/4).
- **Quantity > 1:** two rows —
  1. Product name alone, as its own single full-width column (gets the entire 32
     characters to itself).
  2. `{qty} x {unit price}` (left) and line total (right), as a 2-column row.

This is the same shape approved in brainstorming as "Option C — Hybrid." The key
structural fix is that **price/total is never concatenated into the same string as the
name.** It always renders in its own column via `generator.row()`'s own
alignment/positioning, so even in the rare case a product name is long enough to
overflow 32 characters and get raw-character-split by the library, the total next to
it is unaffected — only the name line wraps.

Both rows use `formatDoubleToCurrency` as today for the price formatting.

## Decision 3: correct data source for line amounts

- Unit price (shown only on the qty>1 second line) = `lineItems.priceAtPurchase`.
- Line total (right-aligned column, both single- and two-line cases) =
  `lineItems.amount`.

Applies symmetrically in `return_ticket.dart`, using each model's own line-total field
(named `subTotal`, not `amount`, on these two types):
`returnLine.priceAtPurchase` / `returnLine.subTotal` (`ReturnLineItemConfirmation`) for
returned items, `exchangeLine.price` / `exchangeLine.subTotal`
(`ExchangeItemConfirmation`) for exchange items.

## Decision 4: dynamic store name (`reciept_ticket.dart` only)

Replace the hardcoded `"Pelangi Baby Shop".toUpperCase()` with
`reciept.storeName.toUpperCase()`.

## Shared helper

`receipt_item_row.dart` exports one function, roughly:

```dart
List<int> printItemRow(
  Generator generator, {
  required String name,
  required int quantity,
  required double unitPrice,
  required double lineTotal,
})
```

It encapsulates the hybrid branching from Decision 2 and returns the generator bytes
for the row(s). Both `reciept_ticket.dart` and `return_ticket.dart` call it per line
item instead of each maintaining their own copy of `formatProductString`.

## Testing / verification

- Unit tests around `printItemRow` aren't meaningful on their own (it returns raw
  ESC/POS bytes), so verification is primarily a manual print test on the actual
  Bluetooth thermal printer covering: a single-quantity item with a short name, a
  multi-quantity item (confirms the `amount` fix), and a long product name (confirms
  the name-only line doesn't corrupt the total next to it).
- Existing widget/notifier tests that reference receipt formatting (if any) should
  continue to pass unchanged, since this only touches the print-byte-generation layer.
