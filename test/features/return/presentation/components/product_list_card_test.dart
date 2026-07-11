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

  testWidgets('applies alternating zebra striping across rows', (tester) async {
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
    expect((secondRowContainer.decoration as BoxDecoration).color, isNotNull);
  });

  testWidgets('restyles the column header background to the accent tint', (
    tester,
  ) async {
    const primary = Colors.blue;
    await tester.pumpWidget(
      wrap(
        theme: ThemeData(
          colorScheme: const ColorScheme.light(primary: primary),
        ),
      ),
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
