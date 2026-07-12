import 'package:flutter/material.dart';
import 'package:viydeb_cashier_pos/core/constant/font_size.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';

class ReceiptItemRow extends StatelessWidget {
  final String name;
  final String sku;
  final String size;
  final int quantity;
  final double unitPrice;
  final double lineTotal;

  const ReceiptItemRow({
    super.key,
    required this.name,
    required this.sku,
    required this.size,
    required this.quantity,
    required this.unitPrice,
    required this.lineTotal,
  });

  @override
  Widget build(BuildContext context) {
    final mutedColor = Theme.of(context).colorScheme.secondary.withOpacity(.8);
    const monospace = TextStyle(fontFamily: 'monospace');
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  name,
                  style: monospace.copyWith(
                    fontSize: FontSize.TEXT_SMALL,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                formartToRupiahWithSpaces(lineTotal),
                style: monospace.copyWith(
                  fontSize: FontSize.TEXT_SMALL,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Text(
            '$sku · $size · $quantity × ${formartToRupiahWithSpaces(unitPrice)}',
            style: monospace.copyWith(
              fontSize: FontSize.TEXT_2XS,
              color: mutedColor,
            ),
          ),
        ],
      ),
    );
  }
}
