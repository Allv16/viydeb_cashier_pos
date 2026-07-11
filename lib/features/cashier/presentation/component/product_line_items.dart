import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/buttons/icon_button.dart';
import 'package:viydeb_cashier_pos/common/widgets/chip/chip.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/product_line.dart';
import 'package:flutter/material.dart';

class ProductLineItem extends StatelessWidget {
  final String name;
  final String code;
  final String? type;
  const ProductLineItem({
    super.key,
    required this.name,
    required this.code,
    this.type,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        titleSmallText(name),
        labelLargeText(
          code,
          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
        ),
        bodySmallText(type ?? "", color: Colors.grey.shade500),
      ],
    );
  }
}

class SizeLineItem extends StatelessWidget {
  final String? size;
  final Alignment alignment;
  const SizeLineItem({super.key, this.size, this.alignment = Alignment.center});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: labelLargeText(size ?? "-"),
    );
  }
}

class QtyLineItem extends StatelessWidget {
  final Color? backgroundColor;
  final int qty;
  final VoidCallback? onIncrease;
  final VoidCallback? onDecrease;

  const QtyLineItem({
    super.key,
    required this.qty,
    this.onIncrease,
    this.onDecrease,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (onDecrease != null) ...[
            iconButtonSmallRounded(
              Icon(Icons.remove, size: 16),
              onPressed: onDecrease!,
              color: Theme.of(context).primaryColorLight.withOpacity(0.2),
            ),
          ],
          chipFilled(labelLargeText(qty.toString()), color: backgroundColor),
          if (onIncrease != null) ...[
            iconButtonSmallRounded(
              Icon(Icons.add_outlined, size: 16),
              onPressed: onIncrease!,
              color: Theme.of(context).primaryColorLight.withOpacity(0.2),
            ),
          ],
        ],
      ),
    );
  }
}

class PriceLineItem extends StatelessWidget {
  final double price;
  const PriceLineItem({super.key, required this.price});

  @override
  Widget build(BuildContext context) {
    return labelLargeText(formartToRupiah(price));
  }
}

class MinimumPurchasesLabel extends StatelessWidget {
  final ProductLine productLine;
  const MinimumPurchasesLabel({super.key, required this.productLine});

  @override
  Widget build(BuildContext context) {
    return labelMediumText(
      'Min. Pembelian: ${productLine.product.minPurchase} item',
      color: AppColors.warning,
    );
  }
}

class TotalPriceItem extends StatelessWidget {
  final double total;
  const TotalPriceItem({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    return labelLargeText(formartToRupiah(total));
  }
}
