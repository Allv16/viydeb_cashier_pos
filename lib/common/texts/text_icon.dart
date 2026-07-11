import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:flutter/material.dart';

Row textIcon(IconData icon, Text text) => Row(
  children: [
    Icon(icon, size: 16),
    const SizedBox(width: PaddingConstants.PADDING_XS),
    text,
  ],
);
