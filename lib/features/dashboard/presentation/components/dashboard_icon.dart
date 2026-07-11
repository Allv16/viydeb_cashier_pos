import 'package:viydeb_cashier_pos/core/constant/radius_constant.dart';
import 'package:flutter/material.dart';

class DashboardIcon extends StatelessWidget {
  final Color color;
  final double size;
  final Icon icon;
  const DashboardIcon({
    super.key,
    required this.color,
    this.size = 42,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(RadiusConstants.RADIUS_XS),
      ),
      child: Center(child: icon),
    );
  }
}
