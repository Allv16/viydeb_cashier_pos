import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/stat_item_shimmer.dart';

void main() {
  testWidgets('renders exactly two placeholder bars and no icon container', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: StatItemShimmer(valueWidth: 100, labelWidth: 60),
        ),
      ),
    );

    expect(find.byType(Container), findsNWidgets(2));
  });
}
