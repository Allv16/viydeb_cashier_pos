# Daftar Barang card revamp — design

## Context

The "Daftar Barang" product list card is a shared component,
`ProductListCard` (`lib/features/return/presentation/components/product_list_card.dart`),
used on both the cashier page (left 55% pane, primary product-selection surface for
checkout) and the return page (item lookup for processing a return). This is a purely
visual/structural revamp — no new data, no API changes, no new interaction patterns.
It's driven by visual polish: the current row layout is functional but plain, and has
no explicit overflow handling for long text.

Cashiers primarily add items via barcode scanner (the fast path). This list is used to
manually find a product when: the barcode is missing/unscannable, disambiguating
between multiple size/variant options, checking price without adding to cart, and (on
the return page) matching a physical receipt line back to a product.

## Scope

Applies to the shared `ProductListCard` component — both the cashier page and return
page usages get the new look, since it's one component. Files affected:

- `lib/features/return/presentation/components/product_list_card.dart`
- `lib/features/return/presentation/components/product_item.dart`
- `lib/features/return/presentation/components/pricing_rules_item.dart`
- `lib/features/return/presentation/components/product_item_shimmer.dart`

## Item row content

Current layout (`product_item.dart`) is three lines: product name, then SKU + category
chip, then a separate outlined size/type chip below. New layout is two lines:

1. **Line 1 — product name.** Primary, larger text. Single line, ellipsis-truncated on
   overflow — never wraps to a second line, so every row stays a fixed height.
2. **Line 2 — meta line.** Muted/smaller text, packing SKU code, category chip, and
   size, in that order, all on one line:
   - SKU stays because it's the reliable way to match a return against a printed
     receipt: receipts print the SKU code followed by a mangled name (spaces
     stripped, cut to 13 characters — see `formatProductString` in
     `lib/core/utils/bluetooth_printer/reciept_ticket.dart`), so the name alone isn't
     always enough to identify a line item during a return.
   - Size stays because it's needed to disambiguate between variants of the same
     product.
   - Category is demoted to a small flat-accent-color chip (single consistent accent
     color for every category, not per-category colors) — useful context, not the
     primary scan target.
   - **Overflow priority:** if the meta line doesn't fit, the **category chip
     shrinks/truncates first** (ellipsis inside the chip) since it's the most
     variable-length and least critical piece at a glance. SKU and size keep their
     natural width since they're short, fixed-format strings. No tooltip or
     long-press reveal for truncated text — truncation is final, matching the
     product name's truncation behavior.

## Row background

Add subtle zebra striping (alternating row background tint) across all rows, using
existing theme surface tokens (e.g. `colorScheme.surfaceContainerHighest` or
equivalent already used in the app) — not a new hardcoded color.

## Column header row

The "BARANG / SATUAN / HARGA" header bar keeps its current structure and columns.
Restyle its background from the current `Theme.of(context).primaryColorLight.withOpacity(.3)`
to a subtle accent tint, for visual consistency with the new category chip color (both
should read as "the app's accent color at low opacity").

## Price column

`pricing_rules_item.dart` is structurally unchanged:

- Single pricing tier: one bold price, right-aligned.
- Multiple tiers: stacked rows of (quantity badge) + price, right-aligned, as today.

Only change: align the quantity-badge color to the same accent token used for the new
category chip, so the accent color reads consistently across the row.

## Unit chip

Unchanged. Minor color-token alignment only, no structural change.

## Chevron / action column

Remove the `Tooltip` currently hardcoded to the literal string
`"1 pcs - 30.000, 3 pcs - 25.000"` in `product_list_card.dart`'s `_item` method. It's
dead/fake placeholder data (not derived from the actual product), and is now redundant
since tiered pricing is already visible directly in the price column. Keep the chevron
icon itself as the tap affordance.

## Shimmer loading state

`product_item_shimmer.dart` already renders two shimmer bars (close to the new
layout already); adjust bar widths/proportions to visually mirror the new two-line
row (name bar, then a shorter/narrower meta-line bar) instead of the old
name/SKU-category proportions.

## Theming

All colors come from the existing `Theme.of(context).colorScheme` tokens already used
throughout the app — no literal hex values. This means light/dark theme both continue
to work automatically with no additional work.

## Out of scope

- No changes to search behavior, pagination, or data fetching.
- No changes to the card header (icon + "Daftar Barang" title) or search bar.
- No new information added to the row (e.g. no stock quantity, no product image).
- No layout restructuring (grid/tiles) — row-list structure is kept, per the approved
  "Refined List" direction over grid-tile alternatives explored during brainstorming.
