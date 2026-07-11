import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept_line_items.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/component/product_line_items.dart';
import 'package:flutter/material.dart';

class TransactionDetailTable extends StatelessWidget {
  const TransactionDetailTable({super.key, required this.lineItems});
  final List<RecieptLineItems> lineItems;
  final int _noFlex = 4;
  final int _productFlex = 39;
  final int _sizeFlex = 13;
  final int _qtyFlex = 8;
  final int _priceFlex = 17;
  final int _totalFlex = 15;

  @override
  Widget build(BuildContext context) {
    bool isScrollable = lineItems.length > 5;
    return Column(
      children: [
        Container(
          color: Theme.of(context).primaryColorLight.withOpacity(.3),
          padding: const EdgeInsets.symmetric(
            horizontal: PaddingConstants.PADDING_DEFAULT,
            vertical: PaddingConstants.PADDING_XS,
          ),
          child: _layout(
            verticalPadding: 4,
            noCol: labelMediumText("NO."),
            productCol: labelMediumText("BARANG"),
            qtyCol: labelMediumText("QTY"),
            priceCol: labelMediumText("HARGA"),
            totalCol: labelMediumText("TOTAL"),
          ),
        ),
        ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: isScrollable
                ? MediaQuery.of(context).size.height * .5
                : double.infinity,
          ),
          child: isScrollable
              ? SingleChildScrollView(
                  child: Column(
                    children: List.generate(
                      lineItems.length,
                      (index) => _item(context, lineItems[index], index + 1),
                    ),
                  ),
                )
              : Column(
                  children: List.generate(
                    lineItems.length,
                    (index) => _item(context, lineItems[index], index + 1),
                  ),
                ),
        ),
      ],
    );
  }

  Widget _layout({
    required Widget noCol,
    required Widget productCol,
    required Widget qtyCol,
    required Widget priceCol,
    required Widget totalCol,
    double verticalPadding = PaddingConstants.PADDING_2XS,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: verticalPadding),
      child: Row(
        children: [
          Expanded(
            flex: _noFlex,
            child: Container(alignment: Alignment.centerLeft, child: noCol),
          ),
          Expanded(flex: _productFlex, child: productCol),
          Expanded(
            flex: _qtyFlex,
            child: Container(alignment: Alignment.center, child: qtyCol),
          ),
          Expanded(
            flex: _priceFlex,
            child: Container(alignment: Alignment.center, child: priceCol),
          ),
          Expanded(
            flex: _totalFlex,
            child: Container(alignment: Alignment.centerRight, child: totalCol),
          ),
        ],
      ),
    );
  }

  Container _item(BuildContext context, RecieptLineItems lineItem, int index) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: PaddingConstants.PADDING_DEFAULT,
        vertical: PaddingConstants.PADDING_SMALL,
      ),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            width: .8,
          ),
        ),
      ),
      child: _layout(
        noCol: bodySmallText(
          index.toString(),
          color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
        ),
        productCol: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            labelMediumText(lineItem.productSku),
            labelMediumText(lineItem.productDisplayName),
            bodySmallText(
              lineItem.size,
              color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
            ),
          ],
        ),
        qtyCol: QtyLineItem(
          qty: lineItem.quantity,
          backgroundColor: Theme.of(context).colorScheme.surfaceDim,
        ),
        priceCol: labelLargeText(
          formartToRupiahWithSpaces(lineItem.priceAtPurchase),
        ),
        totalCol: labelLargeText(formartToRupiahWithSpaces(lineItem.amount)),
      ),
    );
  }
}
