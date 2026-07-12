// lib/features/transaction/presentation/components/receipt/receipt_summary_row.dart
import 'package:flutter/material.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/core/constant/font_size.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';

enum ReceiptRowVariant { hero, normal, negative, small }

class ReceiptSummaryRow extends StatelessWidget {
  final String label;
  final double value;
  final ReceiptRowVariant variant;

  const ReceiptSummaryRow({
    super.key,
    required this.label,
    required this.value,
    this.variant = ReceiptRowVariant.normal,
  });

  Color _color(BuildContext context) {
    switch (variant) {
      case ReceiptRowVariant.hero:
        return Theme.of(context).primaryColor;
      case ReceiptRowVariant.negative:
        return AppColors.errorSurface;
      case ReceiptRowVariant.normal:
        return Theme.of(context).colorScheme.onSurface;
      case ReceiptRowVariant.small:
        return Theme.of(context).colorScheme.secondary.withOpacity(.8);
    }
  }

  double _fontSize() {
    switch (variant) {
      case ReceiptRowVariant.hero:
        return FontSize.TEXT_MEDIUM;
      case ReceiptRowVariant.small:
        return FontSize.TEXT_XS;
      case ReceiptRowVariant.normal:
      case ReceiptRowVariant.negative:
        return FontSize.TEXT_SMALL;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _color(context);
    final fontSize = _fontSize();
    final fontWeight =
        variant == ReceiptRowVariant.hero ? FontWeight.bold : FontWeight.normal;
    final style = TextStyle(
      fontFamily: 'monospace',
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(formartToRupiahWithSpaces(value), style: style),
        ],
      ),
    );
  }
}
