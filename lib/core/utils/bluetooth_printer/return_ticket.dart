import 'dart:math';

import 'package:viydeb_cashier_pos/core/utils/date_utils.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return.dart';
import 'package:flutter_esc_pos_utils/flutter_esc_pos_utils.dart';

Future<List<int>> returnTicket(Return returnObj) async {
  List<int> bytes = [];
  // Using default profile
  final profile = await CapabilityProfile.load();
  final generator = Generator(PaperSize.mm58, profile, spaceBetweenRows: 2);
  bytes += generator.setGlobalFont(PosFontType.fontA);
  bytes += generator.reset();

  //Store Name
  bytes += generator.text(
    "Pelangi Baby Shop".toUpperCase(),
    linesAfter: 1,
    styles: PosStyles(
      align: PosAlign.center,
      bold: true,
      underline: true,
      height: PosTextSize.size2,
    ),
  );

  bytes += generator.reset();

  //Invoice Number And Timestamp
  bytes += generator.row([
    PosColumn(
      text: returnObj.invoiceNumber,
      width: 6,
      styles: PosStyles(align: PosAlign.left),
    ),
    PosColumn(
      text: formatDateTime(returnObj.date),
      width: 6,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //Member
  bytes += generator.text(
    "Member: ${returnObj.member?.name ?? "Non Member"}",
    styles: PosStyles(align: PosAlign.left),
  );

  //horizontal line
  bytes += generator.hr();

  //Returned Items
  bytes += generator.text(
    "BARANG RETUR:",
    styles: PosStyles(align: PosAlign.left),
  );

  for (var returnLine in returnObj.returnLineItems) {
    bytes += generator.row([
      PosColumn(
        text: formatProductString(
          code: returnLine.productSku,
          quantity: returnLine.returnedQuantity,
          displayName: returnLine.productRecieptName,
          subtotal: returnLine.priceAtPurchase,
        ),
        width: 12,
        styles: PosStyles(align: PosAlign.left),
      ),
    ]);
  }

  //Total Return Value
  if (returnObj.returnLineItems.length > 1) {
    bytes += generator.row([
      PosColumn(
        text: "TOTAL RETUR:",
        width: 8,
        styles: PosStyles(align: PosAlign.right),
      ),
      PosColumn(
        text: formatDoubleToCurrency(returnObj.totalReturnedValue),
        width: 4,
        styles: PosStyles(align: PosAlign.right),
      ),
    ]);
  }

  //Exchange Items
  bytes += generator.text(
    "BARANG TUKAR:",
    styles: PosStyles(align: PosAlign.left),
  );

  for (var exchangeLine in returnObj.exchangeItems) {
    bytes += generator.row([
      PosColumn(
        text: formatProductString(
          code: exchangeLine.productSku,
          quantity: exchangeLine.quantity,
          displayName: exchangeLine.productRecieptName,
          subtotal: exchangeLine.price,
        ),
        width: 12,
        styles: PosStyles(align: PosAlign.left),
      ),
    ]);
  }

  //Total Return Value
  if (returnObj.exchangeItems.length > 1) {
    bytes += generator.row([
      PosColumn(
        text: "TOTAL TUKAR:",
        width: 8,
        styles: PosStyles(align: PosAlign.right),
      ),
      PosColumn(
        text: formatDoubleToCurrency(returnObj.totalExchangeValue),
        width: 4,
        styles: PosStyles(align: PosAlign.right),
      ),
    ]);
  }

  bytes += generator.hr();

  //Metode Pembayaran
  bytes += generator.row([
    PosColumn(
      text: "Pembayaran:",
      width: 8,
      styles: PosStyles(align: PosAlign.right),
    ),
    PosColumn(
      text: paymentMethodToString(returnObj.paymentMethod),
      width: 4,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //Deficit
  bytes += generator.row([
    PosColumn(
      text: "Selisih:",
      width: 8,
      styles: PosStyles(align: PosAlign.right),
    ),
    PosColumn(
      text: formatDoubleToCurrency(returnObj.deficit),
      width: 4,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //Deficit
  if (returnObj.shopDiscount > 0) {
    bytes += generator.row([
      PosColumn(
        text: "Diskon:",
        width: 8,
        styles: PosStyles(align: PosAlign.right),
      ),
      PosColumn(
        text: "(${formatDoubleToCurrency(returnObj.shopDiscount)})",
        width: 4,
        styles: PosStyles(align: PosAlign.right),
      ),
    ]);
  }

  //Deficit
  bytes += generator.row([
    PosColumn(
      text: "Kekurangan:",
      width: 8,
      styles: PosStyles(align: PosAlign.right),
    ),
    PosColumn(
      text: formatDoubleToCurrency(returnObj.underpaid),
      width: 4,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //Amount Paid
  bytes += generator.row([
    PosColumn(
      text: "Bayar:",
      width: 8,
      styles: PosStyles(align: PosAlign.right),
    ),
    PosColumn(
      text: formatDoubleToCurrency(returnObj.amountPaid),
      width: 4,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //Change
  if (returnObj.paymentMethod == PaymentMethod.Cash) {
    bytes += generator.row([
      PosColumn(
        text: "Kembalian:",
        width: 8,
        styles: PosStyles(align: PosAlign.right),
      ),
      PosColumn(
        text: formatDoubleToCurrency(returnObj.change),
        width: 4,
        styles: PosStyles(align: PosAlign.right),
      ),
    ]);
  }

  //Dont change the empty lines because neccessary for saving paper
  bytes += generator.emptyLines(2);
  bytes += generator.drawer();
  return bytes;
}

// product name and qty join
String _productNameAndQty(String productName, int quantity) {
  // Ensure the end index does not exceed the length of the string
  int endIndex = min(14, productName.length);
  return " x$quantity ${productName.substring(0, endIndex)}";
}

String formatProductString({
  required String code,
  required int quantity,
  required String displayName,
  required double subtotal,
}) {
  // Format code to 6 digits (pad with spaces if shorter)
  final formattedCode = code.padRight(7);

  // Format quantity with 'x' prefix
  final formattedQuantity = 'x$quantity';

  // Format display name: remove spaces and limit to 12 characters
  final cleanedName = displayName.replaceAll(' ', '');
  final formattedName = cleanedName.length <= 13
      ? cleanedName.padRight(13, ' ')
      : cleanedName.substring(0, 13);

  // Format subtotal with dot as thousand separator
  final formattedSubtotal = formatDoubleToCurrency(subtotal);

  return '$formattedCode $formattedQuantity $formattedName $formattedSubtotal';
}
