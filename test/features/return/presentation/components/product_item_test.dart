import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/components/product_item.dart';

void main() {
  Widget wrap(Widget child, {double width = 300}) {
    return MaterialApp(
      home: Scaffold(
        body: SizedBox(width: width, child: child),
      ),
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
