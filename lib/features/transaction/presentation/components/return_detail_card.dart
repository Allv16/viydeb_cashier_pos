import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/chip/chip.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/component/product_line_items.dart';
import 'package:viydeb_cashier_pos/features/return/domain/exchange_item_confirmation.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return_line_item_confirmation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ReturnDetailTable extends ConsumerWidget {
  final Return returnObj;
  const ReturnDetailTable({super.key, required this.returnObj});

  final int _noFlex = 3;
  final int _productFlex = 30;
  final int _sizeFlex = 13;
  final int _qtyFlex = 8;
  final int _priceFlex = 17;
  final int _totalFlex = 15;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          color: Theme.of(context).primaryColorLight.withOpacity(.3),
          padding: const EdgeInsets.symmetric(
            horizontal: PaddingConstants.PADDING_DEFAULT,
            vertical: PaddingConstants.PADDING_XS,
          ),
          child: _layout(
            verticalPadding: 4,
            typeCol: labelMediumText("TIPE"),
            productCol: labelMediumText("BARANG"),
            qtyCol: labelMediumText("QTY"),
            priceCol: labelMediumText("HARGA"),
            totalCol: labelMediumText("TOTAL"),
          ),
        ),
        ListView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            for (var i = 0; i < returnObj.returnLineItems.length; i++)
              _returnItem(context, returnObj.returnLineItems[i]),
            for (var i = 0; i < returnObj.exchangeItems.length; i++)
              _exchangeItem(context, returnObj.exchangeItems[i]),
          ],
        ),
      ],
    );
  }

  Widget _layout({
    required Widget typeCol,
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
            child: Container(alignment: Alignment.center, child: typeCol),
          ),
          horizontalMarginDefault(),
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

  Container _returnItem(BuildContext context, ReturnLineItemConfirmation item) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: PaddingConstants.PADDING_DEFAULT,
        vertical: PaddingConstants.PADDING_SMALL,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            width: .8,
          ),
        ),
      ),
      child: _layout(
        typeCol: chipIconFilled(
          Icon(
            Icons.south_west_outlined,
            color: Theme.of(context).colorScheme.onPrimaryContainer,
            size: 14,
          ),
          color: Theme.of(context).colorScheme.primaryContainer,
          radius: 4,
          verticalPadding: 8,
          horizontalPadding: 8,
        ),
        productCol: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            labelMediumText(item.productSku),
            labelMediumText(
              item.productDisplayName,
              color: Theme.of(context).colorScheme.onSecondaryContainer,
            ),
            bodySmallText(
              item.size ?? "-",
              color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
            ),
          ],
        ),
        qtyCol: QtyLineItem(
          qty: item.returnedQuantity,
          backgroundColor: Theme.of(context).colorScheme.surfaceDim,
        ),
        priceCol: labelLargeText(
          formartToRupiahWithSpaces(item.priceAtPurchase),
        ),
        totalCol: labelLargeText(formartToRupiahWithSpaces(item.subTotal)),
      ),
    );
  }

  Container _exchangeItem(BuildContext context, ExchangeItemConfirmation item) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: PaddingConstants.PADDING_DEFAULT,
        vertical: PaddingConstants.PADDING_SMALL,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            width: .8,
          ),
        ),
      ),
      child: _layout(
        typeCol: chipIconFilled(
          Icon(
            Icons.north_east_outlined,
            color: AppColors.errorSurface,
            size: 14,
          ),
          color: AppColors.error,
          radius: 4,
          verticalPadding: 8,
          horizontalPadding: 8,
        ),
        productCol: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            labelMediumText(item.productSku),
            labelMediumText(item.productDisplayName),
            bodySmallText(
              item.size ?? "-",
              color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
            ),
          ],
        ),
        qtyCol: QtyLineItem(
          qty: item.quantity,
          backgroundColor: Theme.of(context).colorScheme.surfaceDim,
        ),
        priceCol: labelLargeText(formartToRupiahWithSpaces(item.price)),
        totalCol: labelLargeText(formartToRupiahWithSpaces(item.subTotal)),
      ),
    );
  }
}
