import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/buttons/icon_button.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept_line_items.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/component/product_line_items.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/components/product_item.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/notifier/return_line_items_notifier.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/notifier/total_return_line_items_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ReturnLineItemCard extends ConsumerWidget {
  final int _productFlex = 197;
  final int _sizeFlex = 71;
  final int _qtyFlex = 96;
  final int _priceFlex = 100;
  final int _actionButtonFlex = 44;
  const ReturnLineItemCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<RecieptLineItems> returnLineItems = ref.watch(
      returnLineItemsNotifierProvider,
    );
    final totalReturnedValue = ref.watch(totalReturnLineItemsNotifierProvider);
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: PaddingConstants.PADDING_DEFAULT,
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: PaddingConstants.PADDING_DEFAULT,
              ),
              child: Row(
                children: [
                  Icon(Icons.turn_left_outlined, size: 16),
                  horizontalMargin2XS(),
                  titleMediumText("Barang Dikembalikan"),
                ],
              ),
            ),
            verticalMarginDefault(),
            Container(
              color: Theme.of(context).primaryColorLight.withOpacity(.3),
              padding: const EdgeInsets.symmetric(
                horizontal: PaddingConstants.PADDING_DEFAULT,
                vertical: PaddingConstants.PADDING_XS,
              ),
              child: _layout(
                productCol: labelMediumText("BARANG"),
                qtyCol: labelMediumText("QTY"),
                priceCol: labelMediumText("HARGA"),
                actionButtonCol: SizedBox.shrink(),
              ),
            ),
            Expanded(
              child: returnLineItems.isEmpty
                  ? Center(
                      child: bodySmallText(
                        'Belum ada barang yang dipilih',
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withOpacity(0.5),
                      ),
                    )
                  : ListView.builder(
                      itemCount: returnLineItems.length,
                      itemBuilder: (context, index) {
                        return _item(
                          context,
                          returnLineItems[index],
                          onDecrement: () {
                            ref
                                .read(returnLineItemsNotifierProvider.notifier)
                                .decrementQuantity(index);
                            ref
                                .read(
                                  totalReturnLineItemsNotifierProvider.notifier,
                                )
                                .setTotalReturnLineItems();
                          },
                          onIncrement: () {
                            ref
                                .read(returnLineItemsNotifierProvider.notifier)
                                .incrementQuantity(index);
                            ref
                                .read(
                                  totalReturnLineItemsNotifierProvider.notifier,
                                )
                                .setTotalReturnLineItems();
                          },
                          onDelete: () {
                            ref
                                .read(returnLineItemsNotifierProvider.notifier)
                                .removeProductLine(index);
                            ref
                                .read(
                                  totalReturnLineItemsNotifierProvider.notifier,
                                )
                                .setTotalReturnLineItems();
                          },
                        );
                      },
                    ),
            ),
            Divider(),
            verticalMarginDefault(),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: PaddingConstants.PADDING_DEFAULT,
              ),
              child: Row(
                children: [
                  Expanded(child: titleSmallText("Total:")),
                  titleSmallText(formartToRupiahWithSpaces(totalReturnedValue)),
                ],
              ),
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
    BuildContext context,
    RecieptLineItems lineItem, {
    required VoidCallback onIncrement,
    required onDecrement,
    required onDelete,
  }) {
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
        productCol: ProductItem(
          productSku: lineItem.productSku,
          productName: lineItem.productName,
          productType: lineItem.size.isNotEmpty ? lineItem.size : null,
        ),
        qtyCol: QtyLineItem(
          qty: lineItem.quantity,
          onDecrease: () => onDecrement(),
          onIncrease: () => onIncrement(),
        ),
        priceCol: labelLargeText(
          formartToRupiahWithSpaces(lineItem.priceAtPurchase),
        ),
        actionButtonCol: iconButtonRoundeSmall(
          Icons.delete_outline,
          color: AppColors.error,
          iconColor: AppColors.white,
          () => onDelete(),
        ),
      ),
    );
  }
}
