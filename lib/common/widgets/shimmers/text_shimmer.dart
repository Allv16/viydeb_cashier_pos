import 'package:viydeb_cashier_pos/core/constant/radius_constant.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

const Color shimmerBaseColor = Colors.black12;

class TextShimmer extends StatelessWidget {
  final double width;
  final double height;
  const TextShimmer({super.key, required this.width, this.height = 20});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: shimmerBaseColor,
      highlightColor: shimmerBaseColor.withOpacity(0.23),
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: Theme.of(context).canvasColor.withOpacity(.5),
          borderRadius: BorderRadius.circular(RadiusConstants.RADIUS_2XS),
        ),
      ),
    );
  }
}
