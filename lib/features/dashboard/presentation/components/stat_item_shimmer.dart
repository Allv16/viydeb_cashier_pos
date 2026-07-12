import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:viydeb_cashier_pos/core/constant/radius_constant.dart';

class StatItemShimmer extends StatelessWidget {
  final double valueWidth;
  final double labelWidth;

  const StatItemShimmer({
    super.key,
    required this.valueWidth,
    required this.labelWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.black12,
      highlightColor: Colors.black12.withOpacity(0.23),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 18,
            width: valueWidth,
            decoration: BoxDecoration(
              color: Theme.of(context).canvasColor.withOpacity(.5),
              borderRadius: BorderRadius.circular(RadiusConstants.RADIUS_2XS),
            ),
          ),
          const SizedBox(height: 6),
          Container(
            height: 8,
            width: labelWidth,
            decoration: BoxDecoration(
              color: Theme.of(context).canvasColor.withOpacity(.5),
              borderRadius: BorderRadius.circular(RadiusConstants.RADIUS_2XS),
            ),
          ),
        ],
      ),
    );
  }
}
