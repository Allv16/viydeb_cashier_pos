import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/common/widgets/shimmers/text_shimmer.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/utils/states/error_state.dart';
import 'package:viydeb_cashier_pos/features/cashier/data/dto/response/products_response.dart';
import 'package:viydeb_cashier_pos/features/cashier/data/repository/cashier_repository.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/product.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/notifier/product_search_query_notifier.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/components/pricing_rules_item.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/components/product_item.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/components/product_item_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';

class ProductListCard extends ConsumerStatefulWidget {
  final void Function(Product) onProductTap;
  final VoidCallback? onFocus;
  final int pageSize;
  const ProductListCard({
    super.key,
    required this.onProductTap,
    this.onFocus,
    this.pageSize = 10,
  });

  @override
  ProductListCardState createState() => ProductListCardState();
}

class ProductListCardState extends ConsumerState<ProductListCard> {
  late int pageSize;
  final int _productFlex = 196;
  final int _unitFlex = 71;
  final int _sizeFlex = 71;
  final int _priceFlex = 100;
  final int _actionButtonFlex = 20;
  late TextEditingController fieldText;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    fieldText = TextEditingController();
    pageSize = widget.pageSize;
  }

  @override
  void dispose() {
    fieldText.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var query = ref.watch(productSearchQueryNotifierProvider);
    ref.listen(productSearchQueryNotifierProvider, (prev, next) {
      if (prev != next) {
        print("reset scroll position");
        _scrollController.jumpTo(0);
      }
    });
    return Card(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(
              top: PaddingConstants.PADDING_DEFAULT,
              left: PaddingConstants.PADDING_DEFAULT,
              right: PaddingConstants.PADDING_DEFAULT,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.assignment_outlined, size: 16),
                    horizontalMargin2XS(),
                    titleMediumText("Daftar Barang"),
                  ],
                ),
                verticalMarginDefault(),
                SizedBox(
                  height: 42,
                  child: SearchBar(
                    onChanged: (query) => ref
                        .read(productSearchQueryNotifierProvider.notifier)
                        .setQuery(query),
                    controller: fieldText,
                    hintText:
                        "cari berdasarkan kode, nama, atau kategori barang",
                    hintStyle: WidgetStatePropertyAll(
                      Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withOpacity(.6),
                      ),
                    ),
                    leading: Icon(Icons.search),
                    padding: const WidgetStatePropertyAll<EdgeInsets>(
                      EdgeInsets.symmetric(
                        horizontal: PaddingConstants.PADDING_DEFAULT,
                      ),
                    ),
                    trailing: [
                      IconButton(
                        onPressed: () {
                          fieldText.clear();
                          ref
                              .read(productSearchQueryNotifierProvider.notifier)
                              .setQuery('');
                        },
                        icon: Icon(
                          Icons.clear_rounded,
                          color: Theme.of(
                            context,
                          ).colorScheme.onSurface.withOpacity(.6),
                        ),
                      ),
                    ],
                    elevation: WidgetStatePropertyAll(0),
                  ),
                ),
              ],
            ),
          ),
          verticalMarginDefault(),
          Container(
            color: Theme.of(context).colorScheme.primary.withOpacity(.08),
            padding: const EdgeInsets.symmetric(
              horizontal: PaddingConstants.PADDING_DEFAULT,
              vertical: PaddingConstants.PADDING_XS,
            ),
            child: _layout(
              productCol: labelMediumText("BARANG"),
              unitCol: labelMediumText("SATUAN"),
              priceCol: labelMediumText("HARGA"),
              actionButtonCol: SizedBox.shrink(),
            ),
          ),
          Expanded(
            child: Consumer(
              builder: (context, ref, child) {
                // Fetch the first page to check for errors
                final firstPageAsync = ref.watch(
                  fetchProductsProvider(
                    page: 1,
                    pageSize: pageSize,
                    query: query,
                  ),
                );

                return firstPageAsync.when(
                  error: (error, stackTrace) {
                    // Display the error state only once
                    return ListView(
                      children: [
                        ErrorState(
                          subtitle: 'Gagal memuat data',
                          error: error,
                          onRetry: () {
                            ref.invalidate(
                              fetchProductsProvider(
                                page: 1,
                                pageSize: pageSize,
                                query: query,
                              ),
                            );
                          },
                        ),
                      ],
                    );
                  },
                  loading: () => ListView.builder(
                    itemBuilder: (context, index) =>
                        _itemShimmer(context, index),
                  ),
                  data: (response) {
                    // If no error, proceed with the ListView.builder
                    return ListView.builder(
                      controller: _scrollController,
                      itemBuilder: (context, index) {
                        final page = index ~/ pageSize + 1;
                        final indexInPage = index % pageSize;

                        final productsResponseAsync = ref.watch(
                          fetchProductsProvider(
                            page: page,
                            pageSize: pageSize,
                            query: query,
                          ),
                        );

                        return productsResponseAsync.when(
                          error: (error, stackTrace) {
                            // Handle errors for individual pages
                            return bodyMediumText("Error");
                          },
                          loading: () => _itemShimmer(context, index),
                          data: (response) {
                            if (indexInPage >= response.products!.length) {
                              return null; // Skip rendering if the index is out of bounds
                            }
                            final product = response.products![indexInPage];
                            return _item(context, product, index);
                          },
                        );
                      },
                    );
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
    required Widget unitCol,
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
            flex: _unitFlex,
            child: Container(alignment: Alignment.center, child: unitCol),
          ),
          Expanded(
            flex: _priceFlex,
            child: Container(alignment: Alignment.centerRight, child: priceCol),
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

  Widget _item(BuildContext context, Product product, int index) {
    return InkWell(
      key: ValueKey('product-row-${product.id}'),
      onTap: () => widget.onProductTap(product),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: PaddingConstants.PADDING_DEFAULT,
          vertical: PaddingConstants.PADDING_SMALL,
        ),
        decoration: BoxDecoration(
          color: index.isOdd
              ? Theme.of(
                  context,
                ).colorScheme.surfaceContainerHighest.withOpacity(.4)
              : null,
          border: Border(
            bottom: BorderSide(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              width: .8,
            ),
          ),
        ),
        child: _layout(
          productCol: ProductItem(
            productSku: product.variant.sku,
            productName: product.name,
            productCategory: product.category,
            productType: product.variant.size,
          ),
          unitCol: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: PaddingConstants.PADDING_2XS,
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(4),
            ),
            child: bodySmallText(product.unit),
          ),
          priceCol: PricingRulesItem(
            pricingRules: product.variant.pricingRules,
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

  Widget _itemShimmer(BuildContext context, int index) {
    return Shimmer.fromColors(
      baseColor: Colors.black87,
      highlightColor: Colors.black87.withOpacity(.23),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: PaddingConstants.PADDING_DEFAULT,
          vertical: PaddingConstants.PADDING_SMALL,
        ),
        decoration: BoxDecoration(
          color: index.isOdd
              ? Theme.of(
                  context,
                ).colorScheme.surfaceContainerHighest.withOpacity(.1)
              : null,
          border: Border(
            bottom: BorderSide(
              color: Theme.of(
                context,
              ).colorScheme.surfaceContainerHighest.withOpacity(.1),
              width: .8,
            ),
          ),
        ),
        child: _layout(
          productCol: ProductItemShimmer(),
          unitCol: TextShimmer(width: 30, height: 15),
          priceCol: TextShimmer(width: 50, height: 15),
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
