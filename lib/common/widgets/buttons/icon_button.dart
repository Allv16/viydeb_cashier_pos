import 'package:viydeb_cashier_pos/common/widgets/chip/chip.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/constant/radius_constant.dart';
import 'package:flutter/material.dart';

IconButton iconButtonDefault(
  IconData icon,
  Function onPressed, {
  Color? color,
}) => IconButton(
  onPressed: () => onPressed(),
  icon: Icon(icon),
  style: IconButton.styleFrom(
    backgroundColor: Colors.grey.shade200,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(RadiusConstants.RADIUS_XS),
    ),
  ),
);

IconButton iconButtonRounded(
  IconData icon,
  Function onPressed, {
  Color? color,
}) => IconButton(
  onPressed: () => onPressed(),
  icon: Icon(icon),
  style: IconButton.styleFrom(
    backgroundColor: Colors.grey.shade200,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(RadiusConstants.RADIUS_6XL),
    ),
  ),
);

IconButton iconButtonRoundeSmall(
  IconData icon,
  Function onPressed, {
  Color? color,
  Color? iconColor,
}) => IconButton(
  onPressed: () => onPressed(),
  icon: Icon(icon, color: iconColor),
  style: IconButton.styleFrom(
    backgroundColor: color,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(RadiusConstants.RADIUS_XS),
    ),
  ),
);

Widget iconButtonSmallRounded(
  Icon icon, {
  required VoidCallback onPressed,
  Color? color,
}) => InkWell(
  onTap: onPressed,
  borderRadius: BorderRadius.circular(RadiusConstants.RADIUS_6XL),
  child: chipIconFilled(icon, color: color, radius: RadiusConstants.RADIUS_6XL),
);

Widget iconButtonWithSubtitle({
  required Icon icon,
  required Widget subtitle,
  VoidCallback? onPressed,
  Color? color,
}) => IconButton.filled(
  onPressed: onPressed,
  icon: Column(children: [icon, subtitle]),
  style: IconButton.styleFrom(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(RadiusConstants.RADIUS_XS),
    ),
    padding: EdgeInsets.symmetric(
      horizontal: PaddingConstants.PADDING_LARGE,
      vertical: PaddingConstants.PADDING_SMALL,
    ),
  ),
);

Widget iconButtonOutlinedWithSubtitle({
  required Icon icon,
  required Widget subtitle,
  VoidCallback? onPressed,
  Color? color,
}) => IconButton.outlined(
  onPressed: onPressed,
  icon: Column(children: [icon, subtitle]),
  style: IconButton.styleFrom(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(RadiusConstants.RADIUS_XS),
    ),
    padding: EdgeInsets.symmetric(
      horizontal: PaddingConstants.PADDING_LARGE,
      vertical: PaddingConstants.PADDING_SMALL,
    ),
  ),
);
