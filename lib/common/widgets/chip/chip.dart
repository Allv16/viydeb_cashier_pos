import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/constant/radius_constant.dart';
import 'package:flutter/material.dart';

Container chipFilled(Widget text, {Color? color}) => Container(
  constraints: const BoxConstraints(minWidth: 32),
  alignment: Alignment.center,
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(RadiusConstants.RADIUS_XS),
    color: color ?? Colors.transparent,
  ),
  child: Padding(
    padding: const EdgeInsets.all(PaddingConstants.PADDING_XS),
    child: text,
  ),
);

Container chipIconFilled(
  Icon icon, {
  Color? color,
  double? radius,
  double? verticalPadding,
  double? horizontalPadding,
}) => Container(
  alignment: Alignment.center,
  padding: EdgeInsets.symmetric(
    vertical: verticalPadding ?? PaddingConstants.PADDING_2XS,
    horizontal: horizontalPadding ?? PaddingConstants.PADDING_2XS,
  ),
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(radius ?? RadiusConstants.RADIUS_XS),
    color: color ?? Colors.transparent,
  ),
  child: icon,
);

Container chipIconFilledWithSubtitle({
  required Icon icon,
  required Widget subtitle,
  Color? color,
  double? radius,
}) => Container(
  alignment: Alignment.center,
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(radius ?? RadiusConstants.RADIUS_XS),
    color: color ?? Colors.transparent,
  ),
  child: Padding(
    padding: const EdgeInsets.symmetric(
      horizontal: PaddingConstants.PADDING_LARGE,
      vertical: PaddingConstants.PADDING_SMALL,
    ),
    child: Column(children: [icon, subtitle]),
  ),
);
