import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:flutter/material.dart';

class ProductItem extends StatelessWidget {
  final String productSku;
  final String productName;
  final String? productCategory;
  final String? productType;
  const ProductItem({
    super.key,
    required this.productSku,
    required this.productName,
    this.productCategory,
    this.productType,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        labelMediumText(productName),
        productCategory == null
            ? bodySmallText(productSku)
            : Row(
                children: [
                  bodySmallText(
                    productSku,
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withOpacity(.7),
                  ),
                  horizontalMargin2XS(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: PaddingConstants.PADDING_2XS,
                    ),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      productCategory!,
                      style: Theme.of(context).textTheme.labelSmall!.copyWith(
                        color: Theme.of(
                          context,
                        ).colorScheme.onPrimaryContainer.withOpacity(.7),
                      ),
                    ),
                  ),
                ],
              ),
        verticalMargin2XS(),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: PaddingConstants.PADDING_2XS,
          ),
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).colorScheme.outline,
              width: .5,
            ),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            productType ?? "-",
            style: Theme.of(context).textTheme.labelSmall!.copyWith(
              color: Theme.of(
                context,
              ).colorScheme.onPrimaryContainer.withOpacity(.7),
            ),
          ),
        ),
      ],
    );
  }
}
