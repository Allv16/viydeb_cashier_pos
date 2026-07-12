import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/stat_item.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/stat_row.dart';

void main() {
  Widget wrap(Widget child) {
    return MaterialApp(home: Scaffold(body: child));
  }

  testWidgets('renders every StatItem passed in', (tester) async {
    await tester.pumpWidget(
      wrap(
        const StatRow(
          items: [
            StatItem(value: 'Rp 12.450.000', label: 'Pendapatan Total'),
            StatItem(value: '87', label: 'Transaksi'),
            StatItem(value: '214', label: 'Barang Terjual'),
          ],
        ),
      ),
    );

    expect(find.text('Rp 12.450.000'), findsOneWidget);
    expect(find.text('87'), findsOneWidget);
    expect(find.text('214'), findsOneWidget);
  });

  testWidgets('adds a left border divider to every item except the first', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const StatRow(
          items: [
            StatItem(value: 'A', label: 'a'),
            StatItem(value: 'B', label: 'b'),
            StatItem(value: 'C', label: 'c'),
          ],
        ),
      ),
    );

    final firstContainer = tester.widget<Container>(
      find.byKey(const ValueKey('stat-row-item-0')),
    );
    final secondContainer = tester.widget<Container>(
      find.byKey(const ValueKey('stat-row-item-1')),
    );

    expect(firstContainer.decoration, isNull);
    final secondDecoration = secondContainer.decoration as BoxDecoration;
    expect(secondDecoration.border, isNotNull);
  });
}
