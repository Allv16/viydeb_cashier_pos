import 'package:viydeb_cashier_pos/core/constant/font_size.dart';
import 'package:flutter/material.dart';

Text titleLargeText(String text, {Color? color}) => Text(
  text,
  style: TextStyle(
    color: color,
    fontSize: FontSize.TEXT_XL,
    fontWeight: FontWeight.bold,
  ),
);

Text titleMediumText(String text, {Color? color}) => Text(
  text,
  style: TextStyle(
    color: color,
    fontSize: FontSize.TEXT_DEFAULT,
    fontWeight: FontWeight.w600,
  ),
);

Text titleSmallText(String text, {Color? color, bool? isEllipsis}) => Text(
  text,
  overflow: isEllipsis == true ? TextOverflow.ellipsis : null,
  style: TextStyle(
    color: color,
    fontSize: FontSize.TEXT_SMALL,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
  ),
);

Text bodySmallText(String text, {Color? color}) => Text(
  text,
  style: TextStyle(
    color: color,
    fontSize: FontSize.TEXT_XS,
    fontWeight: FontWeight.normal,
    letterSpacing: 0.4,
  ),
);

Text bodyMediumText(String text, {Color? color}) => Text(
  text,
  style: TextStyle(
    color: color,
    fontSize: FontSize.TEXT_SMALL,
    fontWeight: FontWeight.normal,
  ),
);

Text bodyLargeText(String text, {Color? color}) => Text(
  text,
  style: TextStyle(
    color: color,
    fontSize: FontSize.TEXT_DEFAULT,
    fontWeight: FontWeight.normal,
    letterSpacing: 0.5,
  ),
);

Text labelLargeText(String text, {Color? color}) => Text(
  text,
  style: TextStyle(
    color: color,
    fontSize: FontSize.TEXT_SMALL,
    fontWeight: FontWeight.w500,
  ),
);

Text labelMediumText(String text, {Color? color}) => Text(
  text,
  style: TextStyle(
    color: color,
    fontSize: FontSize.TEXT_XS,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
  ),
);
