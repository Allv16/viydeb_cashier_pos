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
