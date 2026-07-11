import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/font_size.dart';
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
    final metaColor = Theme.of(context).colorScheme.onSurface.withOpacity(.7);
    final metaStyle = TextStyle(
      fontSize: FontSize.TEXT_XS,
      fontWeight: FontWeight.normal,
      letterSpacing: 0.4,
      color: metaColor,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          productName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: FontSize.TEXT_SMALL,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.1,
          ),
        ),
        verticalMargin2XS(),
        Row(
          children: [
            Text(productSku, style: metaStyle),
            if (productCategory != null) ...[
              horizontalMargin2XS(),
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: PaddingConstants.PADDING_2XS,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withOpacity(.15),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    productCategory!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: FontSize.TEXT_2XS,
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
              ),
            ],
            if (productType != null) ...[
              horizontalMargin2XS(),
              Text(productType!, style: metaStyle),
            ],
          ],
        ),
      ],
    );
  }
}
