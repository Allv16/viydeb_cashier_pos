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
        tester.widget<CustomPaint>(
          find.descendant(
            of: find.byType(ReceiptDashedDivider),
            matching: find.byType(CustomPaint),
          ),
        ).painter as DashedLinePainter;
    expect(painter.color, outlineVariant);
  });

  testWidgets('uses an explicit color override when provided', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: ReceiptDashedDivider(color: Colors.orange)),
      ),
    );

    final painter =
        tester.widget<CustomPaint>(
          find.descendant(
            of: find.byType(ReceiptDashedDivider),
            matching: find.byType(CustomPaint),
          ),
        ).painter as DashedLinePainter;
    expect(painter.color, Colors.orange);
  });
}
