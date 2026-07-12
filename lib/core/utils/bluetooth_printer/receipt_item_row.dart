import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:flutter_esc_pos_utils/flutter_esc_pos_utils.dart';

List<int> printItemRow(
  Generator generator, {
  required String name,
  required int quantity,
  required double unitPrice,
  required double lineTotal,
}) {
  List<int> bytes = [];

  bytes += generator.row([
    PosColumn(
      text: name,
      width: 12,
      styles: PosStyles(align: PosAlign.left),
    ),
  ]);

  bytes += generator.row([
    PosColumn(
      text: '$quantity x ${formatDoubleToCurrency(unitPrice)}',
      width: 8,
      styles: PosStyles(align: PosAlign.left),
    ),
    PosColumn(
      text: formatDoubleToCurrency(lineTotal),
      width: 4,
      styles: PosStyles(align: PosAlign.right),
    ),
  ]);

  return bytes;
}
