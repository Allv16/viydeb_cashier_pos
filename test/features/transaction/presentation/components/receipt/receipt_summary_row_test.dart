// test/features/transaction/presentation/components/receipt/receipt_summary_row_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_summary_row.dart';

void main() {
  const primary = Colors.blue;
  Widget wrap(Widget child) {
    return MaterialApp(
      theme: ThemeData(colorScheme: const ColorScheme.light(primary: primary)),
      home: Scaffold(body: child),
    );
  }

  testWidgets('renders the label and formatted value', (tester) async {
    await tester.pumpWidget(
      wrap(const ReceiptSummaryRow(label: 'Total', value: 344000)),
    );

    expect(find.text('Total'), findsOneWidget);
    expect(find.text('Rp 344.000'), findsOneWidget);
  });

  testWidgets('hero variant colors both label and value with primaryColor', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const ReceiptSummaryRow(
          label: 'Total',
          value: 344000,
          variant: ReceiptRowVariant.hero,
        ),
      ),
    );

    expect(tester.widget<Text>(find.text('Total')).style!.color, primary);
    expect(
      tester.widget<Text>(find.text('Rp 344.000')).style!.color,
      primary,
    );
  });

  testWidgets('negative variant colors both label and value with errorSurface', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const ReceiptSummaryRow(
          label: 'Kembalian',
          value: 56000,
          variant: ReceiptRowVariant.negative,
        ),
      ),
    );

    expect(
      tester.widget<Text>(find.text('Kembalian')).style!.color,
      AppColors.errorSurface,
    );
  });
}
