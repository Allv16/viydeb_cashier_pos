import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept_line_items.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/transaction_receipt_card.dart';

Reciept _reciept({
  double typedDiscount = 0,
  PaymentMethod paymentMethod = PaymentMethod.Cash,
}) {
  return Reciept(
    transactionId: 'trx-1',
    invoiceNumber: 'TRX20260712007',
    totalAmount: 344000,
    amountPaid: 400000,
    change: 56000,
    typedDiscount: typedDiscount,
    storeName: 'Pelangi Baby Shop',
    transactionDate: DateTime(2026, 7, 12, 10, 41),
    subTotal: 342000,
    lineItems: [
      RecieptLineItems(
        id: 'li-1',
        productSku: 'SKU0123',
        amount: 150000,
        quantity: 2,
        productName: 'Kaos Polos Hitam',
        priceAtPurchase: 75000,
        size: 'L',
      ),
    ],
    paymentMethod: paymentMethod,
    rounding: 2000,
  );
}

Widget wrap(Reciept reciept, {VoidCallback? onReturn}) {
  return MaterialApp(
    home: Scaffold(
      body: TransactionReceiptCard(
        reciept: reciept,
        onPrint: () {},
        onReturn: onReturn,
      ),
    ),
  );
}

void main() {
  // TransactionReceiptCard renders the transaction date via
  // formatDateTimeToEEEEddMMMMyyyy, which formats with the 'id_ID' locale.
  // In production this locale data is loaded once in main() before
  // runApp(); widget tests need the same initialization or intl throws
  // LocaleDataException as soon as the widget builds.
  setUpAll(() async {
    await initializeDateFormatting('id_ID', null);
  });

  testWidgets('hides Subtotal/Diskon when there is no discount', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_reciept(typedDiscount: 0)));

    expect(find.text('Subtotal'), findsNothing);
    expect(find.text('Diskon'), findsNothing);
  });

  testWidgets('shows Subtotal/Diskon when there is a discount', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_reciept(typedDiscount: 10000)));

    expect(find.text('Subtotal'), findsOneWidget);
    expect(find.text('Diskon'), findsOneWidget);
  });

  testWidgets('shows Kembalian for cash payments', (tester) async {
    await tester.pumpWidget(
      wrap(_reciept(paymentMethod: PaymentMethod.Cash)),
    );

    expect(find.text('Kembalian'), findsOneWidget);
  });

  testWidgets('hides Kembalian for non-cash payments', (tester) async {
    await tester.pumpWidget(
      wrap(_reciept(paymentMethod: PaymentMethod.Qris)),
    );

    expect(find.text('Kembalian'), findsNothing);
  });

  testWidgets('always shows the Total Awal, Pembulatan, Total and Bayar rows', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_reciept()));

    expect(find.text('Total Awal'), findsOneWidget);
    expect(find.text('Pembulatan'), findsOneWidget);
    expect(find.text('Total'), findsOneWidget);
    expect(find.text('Bayar'), findsOneWidget);
  });
}
