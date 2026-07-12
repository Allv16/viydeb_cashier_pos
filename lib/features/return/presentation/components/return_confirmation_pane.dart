import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/chip/chip.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/component/product_line_items.dart';
import 'package:viydeb_cashier_pos/features/return/domain/exchange_item_confirmation.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return_confirmation.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return_line_item_confirmation.dart';
import 'package:flutter/material.dart';

class ReturnConfirmationPane extends StatelessWidget {
  static const int _productFlex = 180;
  static const int _sizeFlex = 52;
  static const int _qtyFlex = 80;
  static const int _priceFlex = 92;
  static const int _totalFlex = 92;
  final ReturnConfirmation returnConfirmation;
  final String invoiceNumber;
  const ReturnConfirmationPane({
    super.key,
    required this.returnConfirmation,
    required this.invoiceNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        titleLargeText(
          "Konfirmasi Return Barang",
          color: Theme.of(context).primaryColor,
        ),
        labelLargeText("Nota #$invoiceNumber"),
        verticalMarginDefault(),
        _layout(
          productCol: titleMediumText("Barang"),
          qtyCol: titleMediumText("Qty"),
          priceCol: titleMediumText("Harga"),
          totalCol: titleMediumText("Total"),
        ),
        Divider(),
        Expanded(
          child: ListView(
            children: [
              for (
                var i = 0;
                i < returnConfirmation.returnLineItems.length;
                i++
              )
                _returnedItem(context, returnConfirmation.returnLineItems[i]),
              for (var i = 0; i < returnConfirmation.exchangeItems.length; i++)
                _exchangeItem(context, returnConfirmation.exchangeItems[i]),
            ],
          ),
        ),
        Divider(),
        Row(
          children: [
            Expanded(child: bodyMediumText("Jumlah Barang Dikembalikan")),
            bodyMediumText(
              returnConfirmation.sumOfReturnedQuantity().toString(),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(child: bodyMediumText("Jumlah Barang Ditukar")),
            bodyMediumText(
              returnConfirmation.sumOfExchangeQuantity().toString(),
            ),
          ],
        ),
        verticalMarginSmall(),
        Row(
          children: [
            Expanded(child: bodyMediumText("Total Nilai Barang Dikembalikan")),
            bodyMediumText(
              formartToRupiahWithSpaces(returnConfirmation.totalReturnedValue),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(child: bodyMediumText("Total Nilai Barang Tukar")),
            bodyMediumText(
              formartToRupiahWithSpaces(returnConfirmation.totalExchangeValue),
            ),
          ],
        ),
        verticalMarginSmall(),
        Row(
          children: [
            Expanded(child: bodyMediumText("Selisih Nilai")),
            bodyMediumText(
              formartToRupiahWithSpaces(returnConfirmation.deficit),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(child: bodyMediumText("Diskon Toko")),
            bodyMediumText(
              "(${formartToRupiahWithSpaces(returnConfirmation.shopDiscount)})",
            ),
          ],
        ),
        Row(
          children: [
            Expanded(child: bodyMediumText("Pembulatan")),
            bodyMediumText(
              formartToRupiahWithSpaces(returnConfirmation.rounding),
            ),
          ],
        ),
        verticalMarginSmall(),
        Row(
          children: [
            Expanded(child: titleMediumText("Kekurangan Pembayaran")),
            titleMediumText(
              formartToRupiahWithSpaces(returnConfirmation.underpaid),
            ),
          ],
        ),
      ],
    );
  }

  Widget _layout({
    required Widget productCol,
    required Widget qtyCol,
    required Widget priceCol,
    required Widget totalCol,
  }) {
    return Row(
      children: [
        Expanded(
          flex: _productFlex,
          child: Container(alignment: Alignment.centerLeft, child: productCol),
        ),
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
          child: Container(alignment: Alignment.center, child: totalCol),
        ),
      ],
    );
  }

  Widget _exchangeItem(BuildContext context, ExchangeItemConfirmation item) {
    return _layout(
      productCol: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: PaddingConstants.PADDING_DEFAULT,
        ),
        child: Row(
          children: [
            chipIconFilled(
              Icon(
                Icons.north_east_outlined,
                color: AppColors.errorSurface,
                size: 14,
              ),
              color: AppColors.error,
              radius: 4,
            ),
            horizontalMarginXS(),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  titleSmallText(item.productRecieptName),
                  bodySmallText(
                    item.productSku,
                    color: Theme.of(
                      context,
                    ).colorScheme.secondary.withOpacity(.8),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      qtyCol: QtyLineItem(
        qty: item.quantity,
        backgroundColor: Theme.of(
          context,
        ).colorScheme.secondary.withOpacity(.2),
      ),
      priceCol: labelLargeText(formartToRupiah(item.price)),
      totalCol: labelLargeText(formartToRupiah(item.subTotal)),
    );
  }

  Widget _returnedItem(BuildContext context, ReturnLineItemConfirmation item) {
    return _layout(
      productCol: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: PaddingConstants.PADDING_DEFAULT,
        ),
        child: Row(
          children: [
            chipIconFilled(
              Icon(
                Icons.south_west_outlined,
                color: Theme.of(context).colorScheme.onPrimaryContainer,
                size: 14,
              ),
              color: Theme.of(context).colorScheme.primaryContainer,
              radius: 4,
            ),
            horizontalMarginXS(),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  titleSmallText(item.productDisplayName),
                  bodySmallText(
                    item.productSku,
                    color: Theme.of(
                      context,
                    ).colorScheme.secondary.withOpacity(.8),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      qtyCol: QtyLineItem(
        qty: item.returnedQuantity,
        backgroundColor: Theme.of(
          context,
        ).colorScheme.secondary.withOpacity(.2),
      ),
      priceCol: labelLargeText(formartToRupiah(item.priceAtPurchase)),
      totalCol: labelLargeText(formartToRupiah(item.subTotal)),
    );
  }
}
