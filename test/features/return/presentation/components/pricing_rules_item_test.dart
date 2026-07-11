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
