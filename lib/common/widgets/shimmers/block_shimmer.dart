import 'package:viydeb_cashier_pos/common/widgets/shimmers/text_shimmer.dart';
import 'package:viydeb_cashier_pos/core/constant/radius_constant.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class BlockShimmer extends StatelessWidget {
  final double height;
  final double width;
  final double radius;
  const BlockShimmer({
    super.key,
    required this.height,
    this.width = double.infinity,
    this.radius = RadiusConstants.RADIUS_XS,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: shimmerBaseColor,
      highlightColor: shimmerBaseColor.withOpacity(0.23),
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: Theme.of(context).canvasColor,
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }
}
