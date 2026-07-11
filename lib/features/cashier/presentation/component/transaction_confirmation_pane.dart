import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/product_line.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/transaction_confirmation.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/component/product_line_items.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TransactionConfirmationPane extends ConsumerWidget {
  final TransactionConfirmation transactionConfirmation;
  static const productFlex = 35;
  static const sizeFlex = 12;
  static const qtyFlex = 17;
  static const priceFlex = 19;
  static const totalFlex = 16;

  const TransactionConfirmationPane({
    super.key,
    required this.transactionConfirmation,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        titleLargeText(
          "Konfirmasi Transaksi",
          color: Theme.of(context).primaryColor,
        ),
        verticalMarginDefault(),
        _transactionConfirmationLayout(
          productCol: titleMediumText("Barang"),
          qtyCol: titleMediumText("Qty"),
          priceCol: titleMediumText("Harga"),
          totalCol: titleMediumText("Total"),
        ),
        const Divider(thickness: 2),
        verticalMarginXS(),
        Expanded(
          child: ListView(
            children: [
              for (var lineItem in transactionConfirmation.lineItems)
                _transactionConfirmationItem(context, productLine: lineItem),
            ],
          ),
        ),
        verticalMarginXS(),
        const Divider(thickness: 2),
        Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                bodyMediumText("Jumlah Item"),
                bodyMediumText(
                  transactionConfirmation.lineItems.length.toString(),
                ),
              ],
            ),
            verticalMarginSmall(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                bodyMediumText("Sub Total"),
                bodyMediumText(
                  formartToRupiahWithSpaces(transactionConfirmation.totalPrice),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                bodyMediumText("Diskon Toko"),
                bodyMediumText(
                  "(${formartToRupiahWithSpaces(transactionConfirmation.typedDiscount)})",
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                bodyMediumText("Pembulatan"),
                bodyMediumText(
                  formartToRupiahWithSpaces(transactionConfirmation.rounding),
                ),
              ],
            ),
            verticalMarginSmall(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                titleMediumText("Total"),
                titleMediumText(
                  formartToRupiahWithSpaces(
                    transactionConfirmation.totalAmount,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Container _transactionConfirmationItem(
    BuildContext context, {
    required ProductLine productLine,
  }) => Container(
    padding: const EdgeInsets.only(bottom: PaddingConstants.PADDING_2XS),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _transactionConfirmationLayout(
          productCol: ProductLineItem(
            name: productLine.product.name,
            code: productLine.product.variant.sku,
            type: productLine.product.variant.size,
          ),
          qtyCol: QtyLineItem(
            qty: productLine.quantity,
            backgroundColor: Theme.of(context).colorScheme.surfaceDim,
          ),
          priceCol: PriceLineItem(price: productLine.priceAtPurchase),
          totalCol: TotalPriceItem(total: productLine.subTotal),
        ),
        verticalMarginDefault(),
      ],
    ),
  );

  Row _transactionConfirmationLayout({
    required Widget productCol,
    required Widget qtyCol,
    required Widget priceCol,
    required Widget totalCol,
  }) => Row(
    children: [
      Expanded(
        flex: productFlex,
        child: Container(child: productCol),
      ),
      Expanded(
        flex: qtyFlex,
        child: Container(alignment: Alignment.center, child: qtyCol),
      ),
      Expanded(
        flex: priceFlex,
        child: Container(alignment: Alignment.center, child: priceCol),
      ),
      Expanded(
        flex: totalFlex,
        child: Container(alignment: Alignment.center, child: totalCol),
      ),
    ],
  );
}
