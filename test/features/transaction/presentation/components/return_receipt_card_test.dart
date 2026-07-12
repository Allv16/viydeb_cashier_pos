import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:viydeb_cashier_pos/features/return/domain/exchange_item_confirmation.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return_line_item_confirmation.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/return_receipt_card.dart';

Return _returnObj({
  List<ReturnLineItemConfirmation> returnLineItems = const [],
  List<ExchangeItemConfirmation> exchangeItems = const [],
  double shopDiscount = 0,
  PaymentMethod paymentMethod = PaymentMethod.Cash,
}) {
  return Return(
    id: 'ret-1',
    date: DateTime(2026, 7, 12, 15, 18),
    totalReturnedValue: returnLineItems.fold(0, (sum, i) => sum + i.subTotal),
    totalExchangeValue: exchangeItems.fold(0, (sum, i) => sum + i.subTotal),
    amountPaid: 45000,
    returnLineItems: returnLineItems,
    exchangeItems: exchangeItems,
    shopDiscount: shopDiscount,
    invoiceNumber: 'TRX20260712007',
    change: 0,
    deficit: 12000,
    underpaid: 45000,
    rounding: 1000,
    paymentMethod: paymentMethod,
    transactionId: 'trx-1',
  );
}

ReturnLineItemConfirmation _returnLine({double subTotal = 75000}) {
  return ReturnLineItemConfirmation(
    productSku: 'SKU0123',
    productName: 'Kaos Polos Hitam',
    returnedQuantity: 1,
    priceAtPurchase: 75000,
    size: 'L',
    subTotal: subTotal,
  );
}

ExchangeItemConfirmation _exchangeLine({double subTotal = 135000}) {
  return ExchangeItemConfirmation(
    productSku: 'SKU0999',
    productName: 'Sepatu Sneakers Putih',
    quantity: 1,
    price: 135000,
    size: '42',
    subTotal: subTotal,
  );
}

Widget wrap(Return returnObj) {
  return MaterialApp(
    home: Scaffold(
      body: ReturnReceiptCard(returnObj: returnObj, onPrint: () {}),
    ),
  );
}

void main() {
  // ReturnReceiptCard renders the return date via
  // formatDateTimeToEEEEddMMMMyyyy, which formats with the 'id_ID' locale.
  // In production this locale data is loaded once in main() before
  // runApp(); widget tests need the same initialization or intl throws
  // LocaleDataException as soon as the widget builds.
  setUpAll(() async {
    await initializeDateFormatting('id_ID', null);
  });

  testWidgets('hides DIKEMBALIKAN when there are no returned items', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(_returnObj(exchangeItems: [_exchangeLine()])),
    );

    expect(find.text('DIKEMBALIKAN'), findsNothing);
    expect(find.text('DITUKAR'), findsOneWidget);
  });

  testWidgets('hides DITUKAR when there are no exchanged items', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_returnObj(returnLineItems: [_returnLine()])));

    expect(find.text('DITUKAR'), findsNothing);
    expect(find.text('DIKEMBALIKAN'), findsOneWidget);
  });

  testWidgets('hides Total Retur for a single returned item, shows for two', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_returnObj(returnLineItems: [_returnLine()])));
    expect(find.text('Total Retur'), findsNothing);

    await tester.pumpWidget(
      wrap(
        _returnObj(
          returnLineItems: [_returnLine(), _returnLine(subTotal: 15000)],
        ),
      ),
    );
    expect(find.text('Total Retur'), findsOneWidget);
  });

  testWidgets('hides Diskon when shopDiscount is 0, shows when positive', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_returnObj(shopDiscount: 0)));
    expect(find.text('Diskon'), findsNothing);

    await tester.pumpWidget(wrap(_returnObj(shopDiscount: 5000)));
    expect(find.text('Diskon'), findsOneWidget);
  });

  testWidgets('shows Kembalian only for cash payments', (tester) async {
    await tester.pumpWidget(wrap(_returnObj(paymentMethod: PaymentMethod.Cash)));
    expect(find.text('Kembalian'), findsOneWidget);

    await tester.pumpWidget(wrap(_returnObj(paymentMethod: PaymentMethod.Qris)));
    expect(find.text('Kembalian'), findsNothing);
  });

  testWidgets('always shows Selisih, Kekurangan Awal, Kekurangan and Bayar', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_returnObj()));

    expect(find.text('Selisih'), findsOneWidget);
    expect(find.text('Kekurangan Awal'), findsOneWidget);
    expect(find.text('Kekurangan'), findsOneWidget);
    expect(find.text('Bayar'), findsOneWidget);
  });
}
