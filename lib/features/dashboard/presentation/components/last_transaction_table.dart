import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept_line_items.dart';
import 'package:flutter/material.dart';

class LastTransactionTable extends StatelessWidget {
  const LastTransactionTable({super.key, required this.lineItems});
  final List<RecieptLineItems> lineItems;
  final int _skuFlex = 19;
  final int _productFlex = 45;
  final int _sizeFlex = 8;
  final int _qtyFlex = 9;
  final int _priceFlex = 17;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        Container(
          color: Theme.of(context).primaryColorLight.withOpacity(.3),
          padding: const EdgeInsets.symmetric(
            horizontal: PaddingConstants.PADDING_DEFAULT,
            vertical: PaddingConstants.PADDING_2XS,
          ),
          child: _layout(
            skuCol: labelMediumText("SKU"),
            productCol: labelMediumText("NAMA BARANG"),
            sizeCol: labelMediumText("UK"),
            qtyCol: labelMediumText("QTY"),
            priceCol: labelMediumText("HARGA"),
          ),
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: lineItems.length > 3 ? 4 : lineItems.length,
          itemBuilder: (context, index) {
            final item = lineItems[index];
            if (lineItems.length > 3 && index == 3) {
              return Center(
                child: titleMediumText(
                  "...",
                  color: Theme.of(
                    context,
                  ).colorScheme.secondary.withOpacity(.5),
                ),
              );
            }
            return _item(context, item, index == lineItems.length - 1);
          },
        ),
      ],
    );
  }

  Row _layout({
    required Widget skuCol,
    required Widget productCol,
    required Widget sizeCol,
    required Widget qtyCol,
    required Widget priceCol,
  }) {
    return Row(
      children: [
        Expanded(flex: _skuFlex, child: skuCol),
        Expanded(flex: _productFlex, child: productCol),
        Expanded(flex: _sizeFlex, child: sizeCol),
        Expanded(flex: _qtyFlex, child: qtyCol),
        Expanded(
          flex: _priceFlex,
          child: Container(alignment: Alignment.centerRight, child: priceCol),
        ),
      ],
    );
  }

  Container _item(
    BuildContext context,
    RecieptLineItems lineItem,
    bool isLastItem,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: PaddingConstants.PADDING_DEFAULT,
        vertical: PaddingConstants.PADDING_2XS,
      ),
      decoration: BoxDecoration(
        border: isLastItem
            ? null
            : Border(
                bottom: BorderSide(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  width: .8,
                ),
              ),
      ),
      child: _layout(
        skuCol: bodySmallText(
          lineItem.productSku,
          color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
        ),
        productCol: bodySmallText(
          lineItem.productDisplayName,
          color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
        ),
        sizeCol: bodySmallText(
          lineItem.size,
          color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
        ),
        qtyCol: bodySmallText(
          lineItem.quantity.toString(),
          color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
        ),
        priceCol: bodySmallText(
          formartToRupiahWithSpaces(lineItem.priceAtPurchase),
          color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
        ),
      ),
    );
  }
}
