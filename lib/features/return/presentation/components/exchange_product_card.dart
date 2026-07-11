import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/buttons/icon_button.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/product_line.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/component/product_line_items.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/components/product_item.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/notifier/exchange_product_line_notifier.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/notifier/return_shop_discount_amount.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/notifier/total_exchange_line_items_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ExchangeProductCard extends ConsumerWidget {
  final int _productFlex = 197;
  final int _sizeFlex = 71;
  final int _qtyFlex = 96;
  final int _priceFlex = 100;
  final int _actionButtonFlex = 44;
  const ExchangeProductCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exchangeProduct = ref.watch(exchangeProductLineNotifierProvider);
    final totalValueExchangeProduct = ref.watch(
      totalExchangeLineItemsNotifierProvider,
    );
    final shopDiscountAmount = ref.watch(returnShopDiscountAmountProvider);
    return Card(
      child: Padding(
        padding: EdgeInsets.all(PaddingConstants.PADDING_DEFAULT),
        child: Column(
          children: [
            Row(
              children: [
                Icon(Icons.turn_right_outlined, size: 16),
                horizontalMargin2XS(),
                titleMediumText("Barang Tukar"),
              ],
            ),
            verticalMarginDefault(),
            Container(
              child: _layout(
                productCol: labelMediumText("BARANG"),
                qtyCol: labelMediumText("QTY"),
                priceCol: labelMediumText("HARGA"),
                actionButtonCol: SizedBox.shrink(),
              ),
            ),
            Divider(
              height: 4,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(.5),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: exchangeProduct.length,
                itemBuilder: (context, index) {
                  return _item(
                    context,
                    lineItem: exchangeProduct[index],
                    onDecrease: () {
                      ref
                          .read(exchangeProductLineNotifierProvider.notifier)
                          .decrementQuantity(index);
                      ref
                          .read(totalExchangeLineItemsNotifierProvider.notifier)
                          .updateTotalValueExchangeLineItems();
                    },
                    onIncrease: () {
                      ref
                          .read(exchangeProductLineNotifierProvider.notifier)
                          .incrementQuantity(index);
                      ref
                          .read(totalExchangeLineItemsNotifierProvider.notifier)
                          .updateTotalValueExchangeLineItems();
                    },
                    onDelete: () {
                      ref
                          .read(exchangeProductLineNotifierProvider.notifier)
                          .removeProductLine(index);
                      ref
                          .read(totalExchangeLineItemsNotifierProvider.notifier)
                          .updateTotalValueExchangeLineItems();
                    },
                  );
                },
              ),
            ),
            Divider(
              height: 4,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(.5),
            ),
            Divider(
              height: 4,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(.5),
            ),
            verticalMarginDefault(),
            Row(
              children: [
                Expanded(
                  child: bodyMediumText(
                    "Jumlah Item:",
                    color: Theme.of(
                      context,
                    ).colorScheme.secondary.withOpacity(.8),
                  ),
                ),
                bodyMediumText(exchangeProduct.length.toString()),
              ],
            ),
            verticalMarginXS(),
            Row(
              children: [
                Expanded(
                  child: bodyMediumText(
                    "Diskon Toko:",
                    color: Theme.of(
                      context,
                    ).colorScheme.secondary.withOpacity(.8),
                  ),
                ),
                InkWell(
                  onTap: () async =>
                      await _shopDiscountModalBuilder(context, ref),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bodyMediumText(
                        formartToRupiahWithSpaces(shopDiscountAmount),
                      ),
                      Icon(
                        Icons.edit_outlined,
                        size: 12,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            verticalMarginXS(),
            Row(
              children: [
                Expanded(child: titleSmallText("Total:")),
                titleSmallText(
                  formartToRupiahWithSpaces(totalValueExchangeProduct),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _layout({
    required Widget productCol,
    required Widget qtyCol,
    required Widget priceCol,
    required Widget actionButtonCol,
    double verticalPadding = PaddingConstants.PADDING_2XS,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: verticalPadding),
      child: Row(
        children: [
          Expanded(
            flex: _productFlex,
            child: Container(
              alignment: Alignment.centerLeft,
              child: productCol,
            ),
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
            flex: _actionButtonFlex,
            child: Container(
              alignment: Alignment.centerRight,
              child: actionButtonCol,
            ),
          ),
        ],
      ),
    );
  }

  Container _item(
    BuildContext context, {
    required ProductLine lineItem,
    required VoidCallback onDecrease,
    required VoidCallback onIncrease,
    required VoidCallback onDelete,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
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
        productCol: ProductItem(
          productSku: lineItem.product.variant.sku,
          productName: lineItem.product.name,
          productType: lineItem.product.variant.size,
        ),
        qtyCol: QtyLineItem(
          qty: lineItem.quantity,
          onDecrease: () => onDecrease(),
          onIncrease: () => onIncrease(),
        ),
        priceCol: labelLargeText(
          formartToRupiahWithSpaces(
            lineItem.product.getPrice(lineItem.quantity),
          ),
        ),
        actionButtonCol: iconButtonRoundeSmall(
          Icons.delete_outline,
          color: AppColors.errorSurface,
          iconColor: AppColors.white,
          () => onDelete(),
        ),
      ),
    );
  }
}

Future<void> _shopDiscountModalBuilder(BuildContext context, WidgetRef ref) {
  return showDialog(
    context: context,
    builder: (BuildContext contex) {
      final controller = TextEditingController(
        text: currencyFormatter.formatDouble(
          ref.watch(returnShopDiscountAmountProvider),
        ),
      );
      return Dialog(
        child: Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width / 2.5,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: PaddingConstants.PADDING_LARGE,
            vertical: PaddingConstants.PADDING_2XL,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  "Input Diskon Toko",
                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(height: PaddingConstants.PADDING_2XL),
              titleSmallText("Nominal Diskon Toko"),
              verticalMarginXS(),
              TextField(
                controller: controller,
                keyboardType: TextInputType.number,
                textAlignVertical: TextAlignVertical.center,
                style: Theme.of(context).textTheme.headlineMedium,
                inputFormatters: [currencyFormatter],
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              verticalMarginDefault(),
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: () {
                        ref
                            .read(returnShopDiscountAmountProvider.notifier)
                            .updateAmount(currencyFormatter.getDouble());
                        context.pop();
                      },
                      child: labelLargeText("Set"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
