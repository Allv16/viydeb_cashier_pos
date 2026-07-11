import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/radius_constant.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class OverviewItemShimmer extends StatelessWidget {
  final double titleWidth;
  final double subtitleWidth;
  final double iconSize;
  const OverviewItemShimmer({
    super.key,
    required this.titleWidth,
    required this.subtitleWidth,
    this.iconSize = 42,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.black12,
      highlightColor: Colors.black12.withOpacity(0.23),
      child: Row(
        children: [
          Container(
            height: iconSize,
            width: iconSize,
            decoration: BoxDecoration(
              color: Theme.of(context).canvasColor.withOpacity(.5),
              borderRadius: BorderRadius.circular(RadiusConstants.RADIUS_XS),
            ),
          ),
          horizontalMarginXS(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 16,
                width: titleWidth,
                decoration: BoxDecoration(
                  color: Theme.of(context).canvasColor.withOpacity(.5),
                  borderRadius: BorderRadius.circular(
                    RadiusConstants.RADIUS_2XS,
                  ),
                ),
              ),
              verticalMargin2XS(),
              Container(
                height: 8,
                width: subtitleWidth,
                decoration: BoxDecoration(
                  color: Theme.of(context).canvasColor.withOpacity(.5),
                  borderRadius: BorderRadius.circular(
                    RadiusConstants.RADIUS_2XS,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
