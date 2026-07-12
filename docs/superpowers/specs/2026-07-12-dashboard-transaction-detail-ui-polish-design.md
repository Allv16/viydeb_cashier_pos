# Dashboard + transaction detail UI polish — design

## Context

General visual polish pass on two screens, driven by a specific complaint: the
repeated `OverviewItem` stat pattern (icon in a colored box + number + label) uses a
different accent hue per stat — teal, dusty red, green, amber — across every summary
card on both the dashboard and the transaction detail page. With 4-6 of these per card,
it reads as cluttered ("too much logo and too much color") rather than polished. This is
purely a visual/structural change — no new data, no API changes.

Validated through the brainstorming visual companion: four icon treatments were
compared (current/monochrome/no-icon/bare-icon), "no icons" was picked, then applied
across both screens and refined into two directions depending on the card:

1. Dashboard summary cards keep a compact stat-row shape, just without icons.
2. The transaction detail page's two overview cards (the sale, and its return if any)
   are re-imagined as on-screen receipt slips — since a single transaction/return *is*
   literally one printed receipt, and the current stat-row-plus-table layout doesn't
   reflect that.

## Scope

**Dashboard** (`lib/features/dashboard/presentation/`):
- `components/overview_item.dart`, `components/dashboard_icon.dart` — replaced
- `components/overview_list.dart` (Transaksi, Pengeluaran cards)
- `components/overview_list2.dart` (Kas Bersih, Transaksi Terakhir, Daftar Retur cards)

**Transaction detail** (`lib/features/transaction/presentation/`):
- `transaction_detail_page.dart`
- `components/transaction_detail_overview_card.dart`,
  `components/transaction_detail_table.dart` — replaced
- `components/return_overview_card.dart`, `components/return_detail_card.dart` —
  replaced

**Out of scope:**
- Dashboard list tables (`transaction_table.dart`, `return_table.dart`,
  `last_transaction_table.dart`) — these list many rows for scanning and keep their
  existing table-row layout; only the summary/stat cards above them change.
- The actual thermal-printer output (`reciept_ticket.dart`, `return_ticket.dart`,
  `receipt_item_row.dart`) — unrelated and unchanged. The on-screen "receipt" cards in
  Part 3 borrow the *visual metaphor* and mirror the *ledger structure* of what's
  printed (see below), but this design touches zero print/byte-generation code.
- No new backend fields — every value used already exists on `Reciept` / `Return`.

## Part 1 — Dashboard stat rows

Replace `OverviewItem` (icon + colored box + title/subtitle) with a new `StatItem`:
number on top, small muted uppercase label beneath, no icon. Multiple `StatItem`s in a
row are separated by a thin left-border rule instead of icon boxes providing visual
separation. `DashboardIcon` becomes unused once every `OverviewItem` call site is
migrated, and is deleted.

`StatItem` takes a `variant` instead of an icon/color:
- **`hero`** — the one number per card that matters most at a glance. Rendered in
  `Theme.of(context).primaryColor`, one step larger/bolder than normal stats.
- **`normal`** — default text color (same as today's `titleMediumText`).
- **`negative`** — a value that's a cost/deduction (discount, kembalian). Rendered in
  `AppColors.errorSurface` (reused, not a new color) — muted enough to read as "this
  reduces the total," not an alarm.

Variant assignment per existing card:

| Card | hero | negative | normal |
|---|---|---|---|
| Transaksi (`overview_list.dart`) | Pendapatan Total | Diskon Total | Transaksi, Barang Terjual |
| Pengeluaran (`overview_list.dart`) | Pengeluaran Total | — | Pengeluaran (count) |
| Kas Bersih (`overview_list2.dart`) | Kas Bersih | — | — |
| Transaksi Terakhir (`overview_list2.dart`) | Total Belanja | Kembalian | Item |
| Daftar Retur summary (`overview_list2.dart`) | Total Kekurangan | Total Diskon | Retur (count) |

The divider rule between stats uses the same token already used for row borders
elsewhere in this codebase (`colorScheme.surfaceContainerHighest`, ~0.8px), not a new
color.

## Part 2 — Quick reprint action on "Transaksi Terakhir"

The existing labeled `OutlinedButton.icon` ("Print") in the `Overviewlist2` last-
transaction card becomes an icon-only ghost `IconButton` (print icon, tooltip "Cetak
ulang struk"), positioned where the label button is today (top-right, next to the
title). Same `printReceipt` call, only the visual weight changes — it's a quick,
secondary action, not a card's primary action.

## Part 3 — Receipt-styled cards on the transaction detail page

`TransactionDetailCard` + `TransactionDetailTable` collapse into one new
`TransactionReceiptCard`. `ReturnOverviewCard` + `ReturnDetailTable` collapse into one
new `ReturnReceiptCard`. Both are built from shared pieces so the two stay visually
identical in style:

- **`ReceiptCard`** — the card shell: paper-white background (`AppColors.white`,
  already the closest existing token to an off-white paper tone — no new color), a
  scalloped/perforated notch effect at the top and bottom edges (new `ScallopedEdge`
  `CustomPainter`, colored to match whatever sits behind the card —
  `Theme.of(context).scaffoldBackgroundColor` — so it reads as "torn" against the
  actual page, not a hardcoded mockup backdrop).
- **`ReceiptDashedDivider`** — a small `CustomPainter` drawing a horizontal dashed
  rule (muted `colorScheme.outlineVariant`-equivalent token). Used in place of a plain
  `Divider` everywhere inside the receipt cards, since "dashed rule" is core to reading
  as a receipt.
- **`ReceiptItemRow`** — one line item: product name + line amount on the bold top
  line, `SKU · size · qty × unit price` muted underneath. Replaces the multi-column
  table row.
- **`ReceiptSummaryRow`** — label + value ledger line, reusing the same three color
  variants from Part 1 (`hero` for the final total/kekurangan, `negative` for
  deductions, `normal` otherwise), plus a `small` variant for secondary lines like
  Selisih.
- Font: the receipt cards render text with Flutter's generic `monospace` font family
  fallback (no bundled asset, no new dependency) to read as a receipt; the rest of the
  app keeps `Barlow`. This is scoped to `ReceiptCard`'s subtree only.

Both existing print actions (`printReceipt`, `printReturnReceipt`) are kept as labeled
outline buttons at the bottom of their respective receipt card — they're the primary
action on this page, unlike the dashboard's quick-action icon button in Part 2.
`Ajukan Pengembalian` stays as today, next to Print Nota.

### `TransactionReceiptCard` ledger

Mirrors `reciept_ticket.dart`'s structure exactly, so the on-screen card matches what
actually gets printed:

1. Centered header: invoice number (`hero`), date/time, `PaymentMethodLabel` (existing
   widget, unchanged — not reinvented as a one-off pill).
2. Dashed rule, then one `ReceiptItemRow` per `reciept.lineItems`.
3. Dashed rule, then the ledger:
   - `Subtotal` (`reciept.subTotal`) + `Diskon` (`reciept.typedDiscount`, `negative`) —
     **only shown if `typedDiscount > 0`**, matching the print logic exactly.
   - `Total Awal` (`reciept.totalAmount - reciept.rounding`, `normal`) — always shown.
   - `Pembulatan` (`reciept.rounding`, `normal`) — always shown.
   - `Total` (`reciept.totalAmount`, `hero`) — always shown.
   - `Bayar` (`reciept.amountPaid`, `normal`) — always shown.
   - `Kembalian` (`reciept.change`, `negative`) — **only if
     `reciept.paymentMethod == PaymentMethod.Cash`**, matching print logic exactly.

### `ReturnReceiptCard` ledger

Mirrors `return_ticket.dart`'s structure exactly:

1. Centered header: "RETUR" + invoice number, date/time, `PaymentMethodLabel`.
2. Dashed rule, then a `DIKEMBALIKAN` section: one `ReceiptItemRow` per
   `returnObj.returnLineItems`, then `Total Retur` (`returnObj.totalReturnedValue`,
   `small`) **only if `returnLineItems.length > 1`**, matching print logic.
3. A `DITUKAR` section: one `ReceiptItemRow` per `returnObj.exchangeItems`, then
   `Total Tukar` (`returnObj.totalExchangeValue`, `small`) **only if
   `exchangeItems.length > 1`**, matching print logic. Section omitted entirely if
   `exchangeItems` is empty (same for `DIKEMBALIKAN` if `returnLineItems` is empty).
4. Dashed rule, then the ledger:
   - `Selisih` (`returnObj.deficit`, `small`/`negative`) — always shown.
   - `Diskon` (`returnObj.shopDiscount`, `small`/`negative`) — only if
     `shopDiscount > 0`.
   - `Kekurangan Awal` (`returnObj.underpaid - returnObj.rounding`, `normal`) —
     always shown.
   - `Pembulatan` (`returnObj.rounding`, `normal`) — always shown.
   - `Kekurangan` (`returnObj.underpaid`, `hero`) — always shown, this is the one
     number a cashier needs to collect.
   - `Bayar` (`returnObj.amountPaid`, `normal`) — always shown.
   - `Kembalian` (`returnObj.change`, `negative`) — only if
     `returnObj.paymentMethod == PaymentMethod.Cash`.

`transaction_detail_page.dart`'s loading/error shimmer states (`_headerLoadingState`,
`_loadingState`) are updated to approximate the new receipt card's proportions (a
centered block, then several thin lines) rather than the old table-row shimmer shape.

## Theming

No hardcoded hex values beyond what's already in `AppColors`/`Theme.of(context)`
elsewhere in the codebase. `hero`/`normal`/`negative` map to `primaryColor` /
default text color / `AppColors.errorSurface` respectively, reused identically in both
Part 1 and Part 3 for a consistent vocabulary across both screens. The scalloped-edge
painter samples the theme's scaffold background rather than a fixed color, so it
continues to look correct if the app's background ever changes.

## Testing / verification

- This is presentation-layer only; existing repository/notifier tests are unaffected.
- Add/update widget tests for `StatItem` (variant → color mapping) and for the two new
  receipt cards' conditional ledger rows (discount shown/hidden, Kembalian
  shown/hidden by payment method, DIKEMBALIKAN/DITUKAR sections shown/hidden by list
  emptiness) — these conditionals are exactly where a manual visual check would miss a
  regression.
- Manual check on a tablet/emulator: dashboard cards render without icons and with the
  hero/negative color split; transaction detail page renders both receipt cards
  correctly for a transaction with a return, one without, and one with a
  non-cash payment method (to confirm Kembalian correctly hides).
