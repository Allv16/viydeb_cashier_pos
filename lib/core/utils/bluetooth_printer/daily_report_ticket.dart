import 'package:viydeb_cashier_pos/core/utils/date_utils.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:flutter_esc_pos_utils/flutter_esc_pos_utils.dart';

Future<List<int>> dailyReportTicket({
  required double totalTransaction,
  required int transactionCount,
  required double netIncome,
  required double netCash,
  required double totalExpense,
  required int expenseCount,
  required double totalShopDiscount,
  required int soldItemsCount,
  required double totalReturn,
  required int returnCount,
  required double totalReturnDiscount,
}) async {
  List<int> bytes = [];
  // Using default profile
  final profile = await CapabilityProfile.load();
  final generator = Generator(PaperSize.mm58, profile, spaceBetweenRows: 2);
  bytes += generator.setGlobalFont(PosFontType.fontA);
  bytes += generator.reset();

  //Title
  bytes += generator.text(
    "Laporan Penjualan Harian".toUpperCase(),
    linesAfter: 1,
    styles: PosStyles(
      align: PosAlign.center,
      bold: true,
      underline: true,
      height: PosTextSize.size2,
    ),
  );

  bytes += generator.reset();

  //Print Date
  bytes += generator.row([
    PosColumn(
      text: "Tanggal Cetak:",
      width: 6,
      styles: PosStyles(align: PosAlign.left),
    ),
    PosColumn(
      text: formatDateTime(DateTime.now()),
      width: 6,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //Pendapatan Kotor
  bytes += generator.row([
    PosColumn(
      text: "Pendapatan Kotor:",
      width: 8,
      styles: PosStyles(align: PosAlign.right),
    ),
    PosColumn(
      text: formatDoubleToCurrency(totalTransaction),
      width: 4,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //Pendapatan Bersih
  bytes += generator.row([
    PosColumn(
      text: "Pendapatan Bersih:",
      width: 8,
      styles: PosStyles(align: PosAlign.right),
    ),
    PosColumn(
      text: formatDoubleToCurrency(netIncome),
      width: 4,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //Total Diskon
  bytes += generator.row([
    PosColumn(
      text: "Total Diskon Toko:",
      width: 8,
      styles: PosStyles(align: PosAlign.right),
    ),
    PosColumn(
      text: formatDoubleToCurrency(totalShopDiscount),
      width: 4,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //Jumlah Nota
  bytes += generator.row([
    PosColumn(
      text: "Jumlah Nota:",
      width: 8,
      styles: PosStyles(align: PosAlign.right),
    ),
    PosColumn(
      text: transactionCount.toString(),
      width: 4,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //Jumlah Nota
  bytes += generator.row([
    PosColumn(
      text: "Barang Terjual:",
      width: 8,
      styles: PosStyles(align: PosAlign.right),
    ),
    PosColumn(
      text: soldItemsCount.toString(),
      width: 4,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //Kas Diterima
  bytes += generator.row([
    PosColumn(
      text: "Kas Diterima:",
      width: 8,
      styles: PosStyles(align: PosAlign.right),
    ),
    PosColumn(
      text: formatDoubleToCurrency(netCash),
      width: 4,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //Total Pengeluaran
  bytes += generator.row([
    PosColumn(
      text: "Total Pengeluaran:",
      width: 8,
      styles: PosStyles(align: PosAlign.right),
    ),
    PosColumn(
      text: formatDoubleToCurrency(totalExpense),
      width: 4,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //Jumlah Pengeluaran
  bytes += generator.row([
    PosColumn(
      text: "Jumlah Pengeluaran:",
      width: 8,
      styles: PosStyles(align: PosAlign.right),
    ),
    PosColumn(
      text: expenseCount.toString(),
      width: 4,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //Total Retur
  bytes += generator.row([
    PosColumn(
      text: "Total Retur:",
      width: 8,
      styles: PosStyles(align: PosAlign.right),
    ),
    PosColumn(
      text: formatDoubleToCurrency(totalReturn),
      width: 4,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //Jumlah Retur
  bytes += generator.row([
    PosColumn(
      text: "Jumlah Retur:",
      width: 8,
      styles: PosStyles(align: PosAlign.right),
    ),
    PosColumn(
      text: returnCount.toString(),
      width: 4,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  //Total Diskon Retur
  bytes += generator.row([
    PosColumn(
      text: "Total Diskon Retur:",
      width: 8,
      styles: PosStyles(align: PosAlign.right),
    ),
    PosColumn(
      text: formatDoubleToCurrency(totalReturnDiscount),
      width: 4,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  bytes += generator.emptyLines(2);
  bytes += generator.drawer();
  return bytes;
}
