// test/features/transaction/presentation/components/receipt/receipt_card_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_card.dart';

void main() {
  testWidgets('renders its child inside a white receipt surface', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: ReceiptCard(child: Text('slip content'))),
      ),
    );

    expect(find.text('slip content'), findsOneWidget);
    final container = tester.widget<Container>(
      find.ancestor(
        of: find.text('slip content'),
        matching: find.byType(Container),
      ),
    );
    expect(container.color, AppColors.white);
  });

  testWidgets('paints a scalloped edge above and below the card', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: ReceiptCard(child: Text('slip content'))),
      ),
    );

    final painters = tester
        .widgetList<CustomPaint>(find.byType(CustomPaint))
        .map((w) => w.painter)
        .whereType<ScallopedEdgePainter>()
        .toList();

    expect(painters, hasLength(2));
    expect(painters.where((p) => p.centerAtBottom).length, 1);
    expect(painters.where((p) => !p.centerAtBottom).length, 1);
  });
}
