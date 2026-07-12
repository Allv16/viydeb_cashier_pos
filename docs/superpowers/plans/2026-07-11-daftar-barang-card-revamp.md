# Daftar Barang Card Revamp Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Revamp the shared `ProductListCard` product-row UI (name/SKU/category/size layout, zebra striping, header tint, quantity-badge color, shimmer proportions) purely visually, with no data or API changes.

**Architecture:** Four independent widget-level edits in `lib/features/return/presentation/components/`: `product_item.dart` (row content), `pricing_rules_item.dart` (price column color), `product_item_shimmer.dart` (loading placeholder), and `product_list_card.dart` (header background, zebra striping, tooltip removal). `ProductItem` is shared beyond the Daftar Barang list (also used by `return_line_item_card.dart`, `invoice_product_line_card.dart`, `exchange_product_card.dart`) — per explicit decision, the revamp applies globally through the shared widget rather than forking a separate component.

**Tech Stack:** Flutter/Dart, `flutter_test` (`WidgetTester`) for TDD, `flutter_riverpod` (`ProviderScope` overrides for the one test that needs live data), existing `Theme.of(context).colorScheme` tokens only — no new packages.

## Global Constraints

- **No literal hex colors.** Every color comes from `Theme.of(context).colorScheme` (or an existing helper already using it). Verified automatically by reading each other's diffs, but reviewers should flag any `Color(0x...)` or named `Colors.*` outside test files.
- **Accent token = `colorScheme.primary`.** Every place the spec calls for "the app's accent color" uses this exact token — not `primaryContainer`, not `secondary`.
  - Category chip: background `colorScheme.primary.withOpacity(.15)`, text `colorScheme.primary`.
  - Quantity badge (`pricing_rules_item.dart`): same two values, replacing the current `primaryContainer`/`onPrimaryContainer` tokens.
  - Column header row background (`product_list_card.dart`): `colorScheme.primary.withOpacity(.08)`, replacing `Theme.of(context).primaryColorLight.withOpacity(.3)`.
- **Zebra striping token = `colorScheme.surfaceContainerHighest`.** Odd rows (`index.isOdd`) get `colorScheme.surfaceContainerHighest.withOpacity(.4)` as their row `Container`'s background; even rows get no background (`null`, i.e. transparent/card color shows through).
- **Product name:** exactly one line, `overflow: TextOverflow.ellipsis`, `maxLines: 1` — never wraps to a second line.
- **Meta line order:** SKU, then category chip (only if category is non-null), then size (only if size is non-null) — in that exact order, all on one row.
- **Meta-line overflow priority:** the category chip is the only element wrapped in `Flexible` (so it shrinks/truncates first via `overflow: TextOverflow.ellipsis, maxLines: 1` inside it); SKU and size render as plain `Text` with no wrapping so they always keep their natural width.
- **No tooltip or long-press reveal** on any truncated text (name or category chip) — truncation is final.
- **Chevron icon stays**, only the `Tooltip` wrapping it is removed.
- **Shimmer proportions:** name bar wider/taller than the meta-line bar, mirroring the two-line layout (exact values given in Task 3).
- All four files keep their current public constructors — no parameter renames, no new required parameters — since three other cards (`return_line_item_card.dart`, `invoice_product_line_card.dart`, `exchange_product_card.dart`) call `ProductItem` with the existing signature and must keep compiling unchanged.

---

### Task 1: ProductItem two-line row layout

**Files:**
- Modify: `lib/features/return/presentation/components/product_item.dart`
- Test: `test/features/return/presentation/components/product_item_test.dart`

**Interfaces:**
- Consumes: nothing from other tasks.
- Produces: `ProductItem` keeps its existing constructor — `ProductItem({required String productSku, required String productName, String? productCategory, String? productType})` — Tasks 2–4 and the three other callers (`return_line_item_card.dart`, `invoice_product_line_card.dart`, `exchange_product_card.dart`) are unaffected by internals as long as this signature is unchanged.

- [ ] **Step 1: Write the failing tests**

Create `test/features/return/presentation/components/product_item_test.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/components/product_item.dart';

void main() {
  Widget wrap(Widget child, {double width = 300}) {
    return MaterialApp(
      home: Scaffold(body: SizedBox(width: width, child: child)),
    );
  }

  testWidgets(
    'renders the product name as a single-line, ellipsis-truncated text',
    (tester) async {
      const name = 'Indomie Goreng Rasa Ayam Bawang Spesial Kemasan Besar';
      await tester.pumpWidget(
        wrap(
          const ProductItem(
            productSku: 'SKU001',
            productName: name,
            productCategory: 'Mie Instan',
            productType: 'Reguler',
          ),
        ),
      );

      final nameFinder = find.text(name);
      expect(nameFinder, findsOneWidget);
      final nameWidget = tester.widget<Text>(nameFinder);
      expect(nameWidget.maxLines, 1);
      expect(nameWidget.overflow, TextOverflow.ellipsis);
    },
  );

  testWidgets(
    'renders SKU, category chip, and size in that order on the meta line',
    (tester) async {
      await tester.pumpWidget(
        wrap(
          const ProductItem(
            productSku: 'SKU001',
            productName: 'Indomie Goreng',
            productCategory: 'Mie Instan',
            productType: 'Reguler',
          ),
        ),
      );

      final skuX = tester.getTopLeft(find.text('SKU001')).dx;
      final categoryX = tester.getTopLeft(find.text('Mie Instan')).dx;
      final sizeX = tester.getTopLeft(find.text('Reguler')).dx;

      expect(skuX, lessThan(categoryX));
      expect(categoryX, lessThan(sizeX));
    },
  );

  testWidgets('omits the category chip when productCategory is null', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const ProductItem(
          productSku: 'SKU001',
          productName: 'Indomie Goreng',
          productType: 'Reguler',
        ),
      ),
    );

    expect(find.text('SKU001'), findsOneWidget);
    expect(find.text('Reguler'), findsOneWidget);
  });

  testWidgets('omits the size text when productType is null', (tester) async {
    await tester.pumpWidget(
      wrap(
        const ProductItem(
          productSku: 'SKU001',
          productName: 'Indomie Goreng',
          productCategory: 'Mie Instan',
        ),
      ),
    );

    expect(find.text('SKU001'), findsOneWidget);
    expect(find.text('Mie Instan'), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run tests to verify they fail**

Run: `flutter test test/features/return/presentation/components/product_item_test.dart`
Expected: FAIL — the current `product_item.dart` renders the name via `labelMediumText` (no `maxLines`/`overflow` set, so `nameWidget.maxLines` is `null`, not `1`), and lays out SKU/category/size across two separate rows (a `Row` for SKU+category, then a *separate* outlined `Container` below for size) rather than one ordered meta line — so the ordering assertions and the "omits size when null" assertion (current code renders `productType ?? "-"` — never omits) also fail.

- [ ] **Step 3: Replace the implementation**

Replace the full contents of `lib/features/return/presentation/components/product_item.dart`:

```dart
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/font_size.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:flutter/material.dart';

class ProductItem extends StatelessWidget {
  final String productSku;
  final String productName;
  final String? productCategory;
  final String? productType;
  const ProductItem({
    super.key,
    required this.productSku,
    required this.productName,
    this.productCategory,
    this.productType,
  });

  @override
  Widget build(BuildContext context) {
    final metaColor = Theme.of(context).colorScheme.onSurface.withOpacity(.7);
    final metaStyle = TextStyle(
      fontSize: FontSize.TEXT_XS,
      fontWeight: FontWeight.normal,
      letterSpacing: 0.4,
      color: metaColor,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          productName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: FontSize.TEXT_SMALL,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.1,
          ),
        ),
        verticalMargin2XS(),
        Row(
          children: [
            Text(productSku, style: metaStyle),
            if (productCategory != null) ...[
              horizontalMargin2XS(),
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: PaddingConstants.PADDING_2XS,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary.withOpacity(.15),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    productCategory!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: FontSize.TEXT_2XS,
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
              ),
            ],
            if (productType != null) ...[
              horizontalMargin2XS(),
              Text(productType!, style: metaStyle),
            ],
          ],
        ),
      ],
    );
  }
}
```

- [ ] **Step 4: Run tests to verify they pass**

Run: `flutter test test/features/return/presentation/components/product_item_test.dart`
Expected: PASS (4/4)

- [ ] **Step 5: Commit**

```bash
git add lib/features/return/presentation/components/product_item.dart test/features/return/presentation/components/product_item_test.dart
git commit -m "feat: revamp ProductItem to two-line row with ordered meta line"
```

---

### Task 2: PricingRulesItem accent color alignment

**Files:**
- Modify: `lib/features/return/presentation/components/pricing_rules_item.dart`
- Test: `test/features/return/presentation/components/pricing_rules_item_test.dart`

**Interfaces:**
- Consumes: nothing from other tasks (only the Global Constraints' accent-token values).
- Produces: `PricingRulesItem` keeps its existing constructor — `PricingRulesItem({required List<PricingRule> pricingRules})`.

- [ ] **Step 1: Write the failing test**

Create `test/features/return/presentation/components/pricing_rules_item_test.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/pricing_rule.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/components/pricing_rules_item.dart';

void main() {
  const primary = Colors.blue;

  Widget wrap(Widget child) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: const ColorScheme.light(primary: primary),
      ),
      home: Scaffold(body: child),
    );
  }

  testWidgets(
    'renders the quantity badge using the primary accent color at 15% opacity, with primary-colored text',
    (tester) async {
      await tester.pumpWidget(
        wrap(
          PricingRulesItem(
            pricingRules: [
              PricingRule(currentPrice: 30000, minimumQuantity: 1),
              PricingRule(currentPrice: 25000, minimumQuantity: 3),
            ],
          ),
        ),
      );

      final badgeContainer = tester
          .widgetList<Container>(
            find.descendant(
              of: find.byType(PricingRulesItem),
              matching: find.byType(Container),
            ),
          )
          .first;
      final decoration = badgeContainer.decoration as BoxDecoration;
      expect(decoration.color, primary.withOpacity(.15));

      final quantityText = tester.widget<Text>(find.text('1'));
      expect(quantityText.style?.color, primary);
    },
  );
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/features/return/presentation/components/pricing_rules_item_test.dart`
Expected: FAIL — current code sets the badge background to `colorScheme.primaryContainer.withOpacity(.6)` and text color to `colorScheme.onPrimaryContainer.withOpacity(.6)`, so both `expect` comparisons against `primary`-based colors fail.

- [ ] **Step 3: Update the badge colors**

In `lib/features/return/presentation/components/pricing_rules_item.dart`, replace the badge `Container`'s decoration color and the quantity `Text`'s color:

```dart
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Theme.of(
                          context,
                        ).colorScheme.primary.withOpacity(.15),
                      ),
                      child: Text(
                        pricingRules[i].minimumQuantity.toString(),
                        style: Theme.of(context).textTheme.labelSmall!.copyWith(
                          fontSize: 10,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
```

(This replaces the two `colorScheme.primaryContainer.withOpacity(.6)` / `colorScheme.onPrimaryContainer.withOpacity(.6)` lines — everything else in the file is unchanged.)

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/features/return/presentation/components/pricing_rules_item_test.dart`
Expected: PASS

- [ ] **Step 5: Commit**

```bash
git add lib/features/return/presentation/components/pricing_rules_item.dart test/features/return/presentation/components/pricing_rules_item_test.dart
git commit -m "feat: align pricing-rule quantity badge to accent color token"
```

---

### Task 3: ProductItemShimmer proportions

**Files:**
- Modify: `lib/features/return/presentation/components/product_item_shimmer.dart`
- Test: `test/features/return/presentation/components/product_item_shimmer_test.dart`

**Interfaces:**
- Consumes: nothing from other tasks.
- Produces: `ProductItemShimmer` keeps its existing no-argument constructor.

- [ ] **Step 1: Write the failing test**

Create `test/features/return/presentation/components/product_item_shimmer_test.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/common/widgets/shimmers/text_shimmer.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/components/product_item_shimmer.dart';

void main() {
  testWidgets(
    'renders a wider/taller name bar followed by a narrower/shorter meta-line bar',
    (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: ProductItemShimmer())),
      );

      final bars = tester
          .widgetList<TextShimmer>(find.byType(TextShimmer))
          .toList();

      expect(bars.length, 2);
      expect(bars[0].width, 120);
      expect(bars[0].height, 18);
      expect(bars[1].width, 90);
      expect(bars[1].height, 14);
      expect(bars[1].width, lessThan(bars[0].width));
      expect(bars[1].height, lessThan(bars[0].height));
    },
  );
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/features/return/presentation/components/product_item_shimmer_test.dart`
Expected: FAIL — current code renders `TextShimmer(width: 70, height: 19)` then `TextShimmer(width: 150)` (default `height: 20`), which doesn't match the expected `120/18` and `90/14` values, and the second bar is currently *wider* than the first (150 > 70), the reverse of what the test expects.

- [ ] **Step 3: Update the bar proportions**

Replace the full contents of `lib/features/return/presentation/components/product_item_shimmer.dart`:

```dart
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/common/widgets/shimmers/text_shimmer.dart';
import 'package:flutter/widgets.dart';

class ProductItemShimmer extends StatelessWidget {
  const ProductItemShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextShimmer(width: 120, height: 18),
        verticalMargin2XS(),
        TextShimmer(width: 90, height: 14),
      ],
    );
  }
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/features/return/presentation/components/product_item_shimmer_test.dart`
Expected: PASS

- [ ] **Step 5: Commit**

```bash
git add lib/features/return/presentation/components/product_item_shimmer.dart test/features/return/presentation/components/product_item_shimmer_test.dart
git commit -m "feat: mirror shimmer bar proportions to the two-line row layout"
```

---

### Task 4: ProductListCard header tint, zebra striping, tooltip removal

**Files:**
- Modify: `lib/features/return/presentation/components/product_list_card.dart`
- Test: `test/features/return/presentation/components/product_list_card_test.dart`

**Interfaces:**
- Consumes: `ProductItem`, `PricingRulesItem`, `ProductItemShimmer` (Tasks 1–3) via their existing constructors — no changes required to how `product_list_card.dart` calls them.
- Produces: `ProductListCard` keeps its existing constructor — `ProductListCard({required void Function(Product) onProductTap, VoidCallback? onFocus, int pageSize = 10})`.

- [ ] **Step 1: Write the failing tests**

Create `test/features/return/presentation/components/product_list_card_test.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/features/cashier/data/dto/response/products_response.dart';
import 'package:viydeb_cashier_pos/features/cashier/data/repository/cashier_repository.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/pricing_rule.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/product.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/product_variant.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/components/product_list_card.dart';

Product _product(String id, String name) {
  return Product(
    id: id,
    name: name,
    minPurchase: 1,
    unit: 'pcs',
    category: 'Mie Instan',
    variant: ProductVariant(
      id: '$id-v',
      size: 'Reguler',
      sku: 'SKU$id',
      pricingRules: [PricingRule(currentPrice: 3500, minimumQuantity: 1)],
    ),
  );
}

Widget wrap({ThemeData? theme}) {
  return ProviderScope(
    overrides: [
      fetchProductsProvider(page: 1, pageSize: 50, query: '').overrideWith(
        (ref) async => ProductsResponse(
          message: 'ok',
          products: [
            _product('1', 'Indomie Goreng'),
            _product('2', 'Aqua Botol 600ml'),
          ],
        ),
      ),
    ],
    child: MaterialApp(
      theme: theme,
      home: Scaffold(
        body: SizedBox(
          height: 600,
          child: ProductListCard(pageSize: 50, onProductTap: (_) {}),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets(
    'removes the placeholder pricing tooltip but keeps the chevron icon',
    (tester) async {
      await tester.pumpWidget(wrap());
      await tester.pumpAndSettle();

      expect(find.byType(Tooltip), findsNothing);
      expect(find.byIcon(Icons.arrow_forward_ios_outlined), findsWidgets);
    },
  );

  testWidgets('applies alternating zebra striping across rows', (
    tester,
  ) async {
    await tester.pumpWidget(wrap());
    await tester.pumpAndSettle();

    // Rows are keyed by product id (`product-row-<id>`) specifically so this
    // test can target a row directly — the SearchBar's clear IconButton also
    // renders an InkWell earlier in the tree, so `find.byType(InkWell).at(n)`
    // would not reliably index into the product rows.
    final firstRowContainer = tester.widget<Container>(
      find
          .descendant(
            of: find.byKey(const ValueKey('product-row-1')),
            matching: find.byType(Container),
          )
          .first,
    );
    final secondRowContainer = tester.widget<Container>(
      find
          .descendant(
            of: find.byKey(const ValueKey('product-row-2')),
            matching: find.byType(Container),
          )
          .first,
    );

    expect((firstRowContainer.decoration as BoxDecoration).color, isNull);
    expect(
      (secondRowContainer.decoration as BoxDecoration).color,
      isNotNull,
    );
  });

  testWidgets('restyles the column header background to the accent tint', (
    tester,
  ) async {
    const primary = Colors.blue;
    await tester.pumpWidget(
      wrap(theme: ThemeData(colorScheme: const ColorScheme.light(primary: primary))),
    );
    await tester.pumpAndSettle();

    final headerContainer = tester
        .widgetList<Container>(
          find.ancestor(
            of: find.text('BARANG'),
            matching: find.byType(Container),
          ),
        )
        .firstWhere((c) => c.color != null);

    expect(headerContainer.color, primary.withOpacity(.08));
  });
}
```

- [ ] **Step 2: Run tests to verify they fail**

Run: `flutter test test/features/return/presentation/components/product_list_card_test.dart`
Expected: FAIL — `find.byKey(const ValueKey('product-row-1'))` finds nothing yet (no row carries that key), so the zebra-striping test fails outright; the chevron is still wrapped in a `Tooltip` (first test fails on `findsNothing`); and the header `Container.color` is currently `Theme.of(context).primaryColorLight.withOpacity(.3)`, not `primary.withOpacity(.08)` (third test fails).

- [ ] **Step 3: Update `product_list_card.dart`**

Change the header container's background (in `build`):

```dart
          Container(
            color: Theme.of(context).colorScheme.primary.withOpacity(.08),
            padding: const EdgeInsets.symmetric(
              horizontal: PaddingConstants.PADDING_DEFAULT,
              vertical: PaddingConstants.PADDING_XS,
            ),
            child: _layout(
              productCol: labelMediumText("BARANG"),
              unitCol: labelMediumText("SATUAN"),
              priceCol: labelMediumText("HARGA"),
              actionButtonCol: SizedBox.shrink(),
            ),
          ),
```

Thread `index` through to `_item` and `_itemShimmer` so each row knows its absolute position (needed for zebra striping). In the `loading` case of the outer `firstPageAsync.when(...)`:

```dart
                  loading: () => ListView.builder(
                    itemBuilder: (context, index) => _itemShimmer(context, index),
                  ),
```

In the `data` case's inner `productsResponseAsync.when(...)`:

```dart
                        return productsResponseAsync.when(
                          error: (error, stackTrace) {
                            // Handle errors for individual pages
                            return bodyMediumText("Error");
                          },
                          loading: () => _itemShimmer(context, index),
                          data: (response) {
                            if (indexInPage >= response.products!.length) {
                              return null; // Skip rendering if the index is out of bounds
                            }
                            final product = response.products![indexInPage];
                            return _item(context, product, index);
                          },
                        );
```

Update `_item` to accept `index`, remove the `Tooltip`, and add zebra-striping color to its `BoxDecoration`:

```dart
  Widget _item(BuildContext context, Product product, int index) {
    return InkWell(
      key: ValueKey('product-row-${product.id}'),
      onTap: () => widget.onProductTap(product),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: PaddingConstants.PADDING_DEFAULT,
          vertical: PaddingConstants.PADDING_SMALL,
        ),
        decoration: BoxDecoration(
          color: index.isOdd
              ? Theme.of(context).colorScheme.surfaceContainerHighest.withOpacity(.4)
              : null,
          border: Border(
            bottom: BorderSide(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              width: .8,
            ),
          ),
        ),
        child: _layout(
          productCol: ProductItem(
            productSku: product.variant.sku,
            productName: product.name,
            productCategory: product.category,
            productType: product.variant.size,
          ),
          unitCol: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: PaddingConstants.PADDING_2XS,
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(4),
            ),
            child: bodySmallText(product.unit),
          ),
          priceCol: PricingRulesItem(
            pricingRules: product.variant.pricingRules,
          ),
          actionButtonCol: Icon(
            Icons.arrow_forward_ios_outlined,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(.3),
            size: 16,
          ),
        ),
      ),
    );
  }
```

Update `_itemShimmer` to accept `index` and apply the same zebra tint (at the existing lower opacity already used for its border, so it stays subtle on the shimmer state):

```dart
  Widget _itemShimmer(BuildContext context, int index) {
    return Shimmer.fromColors(
      baseColor: Colors.black87,
      highlightColor: Colors.black87.withOpacity(.23),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: PaddingConstants.PADDING_DEFAULT,
          vertical: PaddingConstants.PADDING_SMALL,
        ),
        decoration: BoxDecoration(
          color: index.isOdd
              ? Theme.of(context).colorScheme.surfaceContainerHighest.withOpacity(.1)
              : null,
          border: Border(
            bottom: BorderSide(
              color: Theme.of(
                context,
              ).colorScheme.surfaceContainerHighest.withOpacity(.1),
              width: .8,
            ),
          ),
        ),
        child: _layout(
          productCol: ProductItemShimmer(),
          unitCol: TextShimmer(width: 30, height: 15),
          priceCol: TextShimmer(width: 50, height: 15),
          actionButtonCol: Icon(
            Icons.arrow_forward_ios_outlined,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(.3),
            size: 16,
          ),
        ),
      ),
    );
  }
```

- [ ] **Step 4: Run tests to verify they pass**

Run: `flutter test test/features/return/presentation/components/product_list_card_test.dart`
Expected: PASS (3/3)

- [ ] **Step 5: Commit**

```bash
git add lib/features/return/presentation/components/product_list_card.dart test/features/return/presentation/components/product_list_card_test.dart
git commit -m "feat: add zebra striping and accent header tint, drop placeholder tooltip"
```
