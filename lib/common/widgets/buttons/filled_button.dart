import 'package:viydeb_cashier_pos/common/widgets/chip/chip.dart';
import 'package:viydeb_cashier_pos/core/constant/radius_constant.dart';
import 'package:flutter/material.dart';

Widget filledButtonRoundedSM(
  Widget text, {
  required VoidCallback onPressed,
  Color? color,
}) => InkWell(
  onTap: onPressed,
  borderRadius: BorderRadius.circular(RadiusConstants.RADIUS_XS),
  child: chipFilled(text, color: color),
);

class FilledButtonFull extends StatelessWidget {
  final Widget text;
  final VoidCallback onPressed;
  final bool isActive;
  final Color? color;
  const FilledButtonFull({
    super.key,
    required this.text,
    required this.onPressed,
    this.color,
    this.isActive = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(onPressed: isActive ? onPressed : null, child: text),
    );
  }
}
