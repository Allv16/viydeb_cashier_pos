import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/constant/radius_constant.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/component/product_list.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ProductListShimmer extends StatelessWidget {
  const ProductListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: PaddingConstants.PADDING_DEFAULT,
        vertical: PaddingConstants.PADDING_XS,
      ),
      child: Shimmer.fromColors(
        baseColor: Colors.black12,
        highlightColor: Colors.black12.withOpacity(0.23),
        child: Row(
          children: [
            Expanded(
              flex: ProductsList.idFlex,
              child: Container(
                height: 20,
                decoration: BoxDecoration(
                  color: Theme.of(context).canvasColor,
                  borderRadius: BorderRadius.circular(
                    RadiusConstants.RADIUS_2XS,
                  ),
                ),
              ),
            ),
            horizontalMarginXS(),
            Expanded(
              flex: ProductsList.unitFlex - 1,
              child: Container(
                height: 20,
                decoration: BoxDecoration(
                  color: Theme.of(context).canvasColor,
                  borderRadius: BorderRadius.circular(
                    RadiusConstants.RADIUS_2XS,
                  ),
                ),
              ),
            ),
            horizontalMarginXS(),
            Expanded(
              flex: ProductsList.ukuranFlex - 1,
              child: Container(
                height: 20,
                decoration: BoxDecoration(
                  color: Theme.of(context).canvasColor,
                  borderRadius: BorderRadius.circular(
                    RadiusConstants.RADIUS_2XS,
                  ),
                ),
              ),
            ),
            horizontalMarginXS(),
            Expanded(
              flex: ProductsList.kategoriFlex,
              child: Container(
                height: 20,
                decoration: BoxDecoration(
                  color: Theme.of(context).canvasColor,
                  borderRadius: BorderRadius.circular(
                    RadiusConstants.RADIUS_2XS,
                  ),
                ),
              ),
            ),
            horizontalMarginXS(),
            Expanded(
              flex: ProductsList.namaFlex,
              child: Container(
                height: 20,
                decoration: BoxDecoration(
                  color: Theme.of(context).canvasColor,
                  borderRadius: BorderRadius.circular(
                    RadiusConstants.RADIUS_2XS,
                  ),
                ),
              ),
            ),
            horizontalMarginXS(),
            Expanded(
              flex:
                  ProductsList.infoFlex +
                  ProductsList.actionButtonFlex +
                  ProductsList.hargaFlex +
                  2,
              child: Container(
                height: 20,
                decoration: BoxDecoration(
                  color: Theme.of(context).canvasColor,
                  borderRadius: BorderRadius.circular(
                    RadiusConstants.RADIUS_2XS,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
