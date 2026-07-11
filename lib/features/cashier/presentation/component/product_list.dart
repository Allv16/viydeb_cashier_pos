import 'package:viydeb_cashier_pos/common/icons/icon_styles.dart';
import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/chip/discount_chip.dart';
import 'package:viydeb_cashier_pos/common/widgets/chip/minimum_purchases_chip.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/cashier/data/dto/response/products_response.dart';
import 'package:viydeb_cashier_pos/features/cashier/data/repository/cashier_repository.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/product.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/notifier/product_line_notifier.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/notifier/product_search_query_notifier.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/component/product_list_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProductsList extends ConsumerWidget {
  const ProductsList({super.key});
  static const height = 42.0;

  static const pageSize = 20;

  static const idFlex = 14;
  static const unitFlex = 9;
  static const ukuranFlex = 7;
  static const kategoriFlex = 20;
  static const namaFlex = 27;
  static const hargaFlex = 12;
  static const infoFlex = 5;
  static const actionButtonFlex = 5;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final query = ref.watch(productSearchQueryNotifierProvider);
    return Expanded(
      child: ListView.builder(
        key: ValueKey(query),
        itemBuilder: (context, index) {
          final page = index ~/ pageSize + 1;
          final indexInPage = index % pageSize;

          final AsyncValue<ProductsResponse> productsResponseAsync = ref.watch(
            fetchProductsProvider(page: page, pageSize: pageSize, query: query),
          );

          return productsResponseAsync.when(
            error: (error, stackTrace) => Text('Error: $error'),
            loading: () => ProductListShimmer(),
            data: (response) {
              if (indexInPage >= response.products!.length) {
                return null;
              }
              final product = response.products![indexInPage];
              return _productListItem(
                context,
                product,
                index,
                onClick: () => ref
                    .read(productLinesNotifierProvider.notifier)
                    .addProductLine(product),
              );
            },
          );
        },
      ),
    );
  }

  Widget _productListItem(
    BuildContext context,
    Product product,
    int index, {
    required VoidCallback onClick,
  }) => Material(
    child: InkWell(
      onTap: () => onClick(),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: PaddingConstants.PADDING_DEFAULT,
        ),
        decoration: BoxDecoration(
          color: index.isOdd
              ? Theme.of(context).canvasColor.withOpacity(0.5)
              : Theme.of(context).primaryColorLight.withOpacity(0.1),
        ),
        height: height,
        child: Row(
          children: [
            Expanded(flex: idFlex, child: bodyMediumText(product.variant.sku)),
            Expanded(flex: unitFlex, child: bodyMediumText(product.unit)),
            Expanded(
              flex: ukuranFlex,
              child: bodyMediumText(product.variant.size ?? "-"),
            ),
            Expanded(
              flex: kategoriFlex,
              child: bodyMediumText(product.category),
            ),
            Expanded(flex: namaFlex, child: bodyMediumText(product.name)),
            Expanded(
              flex: hargaFlex,
              child: bodyMediumText(
                formatDoubleToCurrency(
                  product.variant.pricingRules.first.currentPrice,
                ),
              ),
            ),
            Expanded(flex: infoFlex, child: _getProductState(product)),
            Expanded(
              flex: actionButtonFlex,
              child: iconDefault(Icons.arrow_forward_ios),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _getProductState(Product product) {
    if (product.variant.discountedPrice != null) {
      return discountChip();
    } else if (product.minPurchase != 1) {
      return minimumPurchasesChip(product.minPurchase);
    } else {
      return const SizedBox.shrink();
    }
  }
}
