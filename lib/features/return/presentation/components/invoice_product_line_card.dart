import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept_line_items.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/component/product_line_items.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/components/product_item.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/notifier/return_line_items_notifier.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/notifier/total_return_line_items_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class InvoiceProductLineCard extends ConsumerWidget {
  final List<RecieptLineItems> recieptLineItems;
  final int _productFlex = 269;
  final int _sizeFlex = 71;
  final int _qtyFlex = 36;
  final int _priceFlex = 100;
  final int _actionButtonFlex = 20;

  const InvoiceProductLineCard({super.key, required this.recieptLineItems});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(
              top: PaddingConstants.PADDING_DEFAULT,
              right: PaddingConstants.PADDING_DEFAULT,
              left: PaddingConstants.PADDING_DEFAULT,
            ),
            child: Row(
              children: [
                Icon(Icons.assignment_outlined, size: 16),
                horizontalMargin2XS(),
                titleMediumText("Nota Barang"),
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
            child: ListView.builder(
              itemCount: recieptLineItems.length,
              itemBuilder: (context, index) {
                return _item(
                  context,
                  recieptLineItems[index],
                  onClick: () {
                    ref
                        .read(returnLineItemsNotifierProvider.notifier)
                        .addRecieptLineItems(recieptLineItems[index]);
                    ref
                        .read(totalReturnLineItemsNotifierProvider.notifier)
                        .setTotalReturnLineItems();
                  },
                );
              },
            ),
          ),
        ],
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

  Widget _item(
    BuildContext context,
    RecieptLineItems lineItem, {
    required VoidCallback onClick,
  }) {
    return InkWell(
      onTap: () => onClick(),
      child: Container(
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
            productName: lineItem.productDisplayName,
            productType: lineItem.size.isNotEmpty ? lineItem.size : null,
          ),
          qtyCol: QtyLineItem(
            qty: lineItem.quantity,
            backgroundColor: Theme.of(context).colorScheme.surfaceDim,
          ),
          priceCol: labelLargeText(
            formartToRupiahWithSpaces(lineItem.priceAtPurchase),
          ),
          actionButtonCol: Icon(
            Icons.arrow_forward_ios_outlined,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(.3),
            size: 16,
          ),
        ),
      ),
    );
  }
}
