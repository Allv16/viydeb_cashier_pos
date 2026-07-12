import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/stat_item.dart';

void main() {
  const primary = Colors.blue;
  Widget wrap(Widget child) {
    return MaterialApp(
      theme: ThemeData(colorScheme: const ColorScheme.light(primary: primary)),
      home: Scaffold(body: child),
    );
  }

  testWidgets('renders the value and an uppercased label', (tester) async {
    await tester.pumpWidget(
      wrap(const StatItem(value: 'Rp 12.450.000', label: 'Pendapatan total')),
    );

    expect(find.text('Rp 12.450.000'), findsOneWidget);
    expect(find.text('PENDAPATAN TOTAL'), findsOneWidget);
  });

  testWidgets('hero variant colors the value with the theme primary color', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const StatItem(
          value: 'Rp 12.450.000',
          label: 'Pendapatan Total',
          variant: StatVariant.hero,
        ),
      ),
    );

    final text = tester.widget<Text>(find.text('Rp 12.450.000'));
    expect(text.style!.color, primary);
  });

  testWidgets('negative variant colors the value with AppColors.errorSurface', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const StatItem(
          value: 'Rp 850.000',
          label: 'Diskon Total',
          variant: StatVariant.negative,
        ),
      ),
    );

    final text = tester.widget<Text>(find.text('Rp 850.000'));
    expect(text.style!.color, AppColors.errorSurface);
  });

  testWidgets('normal variant does not use the primary or error color', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(const StatItem(value: '87', label: 'Transaksi')),
    );

    final text = tester.widget<Text>(find.text('87'));
    expect(text.style!.color, isNot(primary));
    expect(text.style!.color, isNot(AppColors.errorSurface));
  });
}
