import 'package:viydeb_cashier_pos/core/constant/radius_constant.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ExpenseListShimmer extends StatelessWidget {
  const ExpenseListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.black12,
      highlightColor: Colors.black12.withOpacity(0.23),
      child: Column(
        children: List.generate(
          10,
          (index) => Column(
            children: [
              Container(
                height: 64,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: index.isOdd
                      ? Theme.of(context).canvasColor.withOpacity(0.5)
                      : Theme.of(context).canvasColor.withOpacity(0.4),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(
                      index == 0 ? RadiusConstants.RADIUS_XS : 0,
                    ),
                    bottom: Radius.circular(
                      index == 10 ? RadiusConstants.RADIUS_XS : 0,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 5),
            ],
          ),
        ),
      ),
    );
  }
}
