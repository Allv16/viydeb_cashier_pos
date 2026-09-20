import 'package:viydeb_cashier_pos/core/utils/bluetooth_printer/receipt_item_row.dart';
import 'package:viydeb_cashier_pos/core/utils/bluetooth_printer/shop_identity.dart';
import 'package:viydeb_cashier_pos/core/utils/date_utils.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:flutter_esc_pos_utils/flutter_esc_pos_utils.dart';

//width 1 = 2 char
//width 2 = 6 char
//width 4 = 13 char

Future<List<int>> recipetTicket(Reciept reciept) async {
  List<int> bytes = [];
  // Using default profile
  final profile = await CapabilityProfile.load();
  final generator = Generator(PaperSize.mm58, profile, spaceBetweenRows: 2);
  bytes += generator.setGlobalFont(PosFontType.fontA);
  bytes += generator.reset();

  //Shop Descriptor
  bytes += generator.text(
    shopDescriptorLine,
    styles: PosStyles(align: PosAlign.center),
  );

  //Store Name
  bytes += generator.text(
    reciept.storeName.toUpperCase(),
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
      text: reciept.invoiceNumber,
      width: 6,
      styles: PosStyles(align: PosAlign.left),
    ),
    PosColumn(
      text: formatDateTime(reciept.transactionDate),
      width: 6,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //Member
  bytes += generator.text(
    "Member: ${reciept.member?.name ?? "Non Member"}",
    styles: PosStyles(align: PosAlign.left),
  );

  //horizontal line
  bytes += generator.hr();

  //Sold Items
  for (var lineItems in reciept.lineItems) {
    bytes += printItemRow(
      generator,
      name: lineItems.productDisplayName,
      quantity: lineItems.quantity,
      unitPrice: lineItems.priceAtPurchase,
      lineTotal: lineItems.amount,
    );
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
      text: paymentMethodToString(reciept.paymentMethod),
      width: 4,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //If had discount then show subtotal and discount other than that just show total
  if (reciept.typedDiscount > 0) {
    //Subtotal
    bytes += generator.row([
      PosColumn(
        text: "Subtotal:",
        width: 8,
        styles: PosStyles(align: PosAlign.right),
      ),
      PosColumn(
        text: formatDoubleToCurrency(reciept.subTotal),
        width: 4,
        styles: PosStyles(align: PosAlign.right),
      ),
    ]);

    //Diskon
    bytes += generator.row([
      PosColumn(
        text: "Diskon:",
        width: 8,
        styles: PosStyles(align: PosAlign.right),
      ),
      PosColumn(
        text: "(${formatDoubleToCurrency(reciept.typedDiscount)})",
        width: 4,
        styles: PosStyles(align: PosAlign.right),
      ),
    ]);
  }

  //Total before rounding
  bytes += generator.row([
    PosColumn(
      text: "Total Awal:",
      width: 8,
      styles: PosStyles(align: PosAlign.right),
    ),
    PosColumn(
      text: formatDoubleToCurrency(reciept.totalAmount - reciept.rounding),
      width: 4,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //Rounding
  bytes += generator.row([
    PosColumn(
      text: "Pembulatan:",
      width: 8,
      styles: PosStyles(align: PosAlign.right),
    ),
    PosColumn(
      text: formatDoubleToCurrency(reciept.rounding),
      width: 4,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //Total
  bytes += generator.row([
    PosColumn(
      text: "Total:",
      width: 8,
      styles: PosStyles(align: PosAlign.right),
    ),
    PosColumn(
      text: formatDoubleToCurrency(reciept.totalAmount),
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
      text: formatDoubleToCurrency(reciept.amountPaid),
      width: 4,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //Change
  if (reciept.paymentMethod == PaymentMethod.Cash) {
    bytes += generator.row([
      PosColumn(
        text: "Kembalian:",
        width: 8,
        styles: PosStyles(align: PosAlign.right),
      ),
      PosColumn(
        text: formatDoubleToCurrency(reciept.change),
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
