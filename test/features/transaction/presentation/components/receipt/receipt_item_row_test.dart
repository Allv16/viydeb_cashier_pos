import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_item_row.dart';

void main() {
  testWidgets('renders the product name and line total on the top line', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ReceiptItemRow(
            name: 'Kaos Polos Hitam',
            sku: 'SKU0123',
            size: 'L',
            quantity: 2,
            unitPrice: 75000,
            lineTotal: 150000,
          ),
        ),
      ),
    );

    expect(find.text('Kaos Polos Hitam'), findsOneWidget);
    expect(find.text('Rp 150.000'), findsOneWidget);
  });

  testWidgets('renders SKU, size, qty and unit price on the sub-line', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ReceiptItemRow(
            name: 'Kaos Polos Hitam',
            sku: 'SKU0123',
            size: 'L',
            quantity: 2,
            unitPrice: 75000,
            lineTotal: 150000,
          ),
        ),
      ),
    );

    expect(find.text('SKU0123 · L · 2 × Rp 75.000'), findsOneWidget);
  });
}
