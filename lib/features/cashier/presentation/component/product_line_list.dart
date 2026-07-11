import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/buttons/icon_button.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/product_line.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/component/product_line_items.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/notifier/product_line_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProductLineList extends ConsumerWidget {
  static const _barangFlex = 39;

  static const _qtyFlex = 23;
  static const _hargaFlex = 21;
  static const _actionButtonFlex = 12;

  const ProductLineList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<ProductLine> productLines = ref.watch(
      productLinesNotifierProvider,
    );
    return Expanded(
      child: productLines.isEmpty
          ? Center(
              child: bodySmallText(
                'Belum ada barang yang dipilih',
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
              ),
            )
          : ListView.builder(
              itemCount: productLines.length,
              itemBuilder: (context, index) {
                final productLine = productLines[index];
                return _productLineItem(
                  context,
                  productLine: productLine,
                  onDelete: () => ref
                      .read(productLinesNotifierProvider.notifier)
                      .removeProductLine(index),
                  onQtyDecrease: () => ref
                      .read(productLinesNotifierProvider.notifier)
                      .decrementQuantity(index),
                  onQtyIncrease: () => ref
                      .read(productLinesNotifierProvider.notifier)
                      .incrementQuantity(index),
                );
              },
            ),
    );
  }

  Container _productLineItem(
    BuildContext context, {
    required ProductLine productLine,
    required VoidCallback onQtyDecrease,
    required VoidCallback onQtyIncrease,
    required VoidCallback onDelete,
  }) => Container(
    padding: const EdgeInsets.only(bottom: PaddingConstants.PADDING_2XS),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        transactionLayout(
          barangCol: ProductLineItem(
            name: productLine.product.name,
            code: productLine.product.variant.sku,
            type: productLine.product.variant.size,
          ),
          qtyCol: QtyLineItem(
            qty: productLine.quantity,
            onDecrease: onQtyDecrease,
            onIncrease: onQtyIncrease,
          ),
          hargaCol: PriceLineItem(
            price: productLine.product.getPrice(productLine.quantity),
          ),
          actionBtnCol: iconButtonRoundeSmall(
            Icons.delete_outline,
            color: AppColors.errorSurface,
            iconColor: AppColors.white,
            onDelete,
          ),
        ),
        if (productLine.quantity < productLine.product.minPurchase)
          MinimumPurchasesLabel(productLine: productLine),
      ],
    ),
  );

  Row transactionLayout({
    required Widget barangCol,
    required Widget qtyCol,
    required Widget hargaCol,
    Widget? actionBtnCol,
  }) => Row(
    children: [
      Expanded(
        flex: _barangFlex,
        child: Container(child: barangCol),
      ),
      Expanded(
        flex: _qtyFlex,
        child: Container(alignment: Alignment.center, child: qtyCol),
      ),
      Expanded(
        flex: _hargaFlex,
        child: Container(alignment: Alignment.center, child: hargaCol),
      ),
      Expanded(
        flex: _actionButtonFlex,
        child: Container(
          alignment: Alignment.centerRight,
          child: actionBtnCol ?? const SizedBox.shrink(),
        ),
      ),
    ],
  );
}
