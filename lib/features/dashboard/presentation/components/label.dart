import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:flutter/material.dart';

class Label extends StatelessWidget {
  final Widget content;
  final Color color;
  const Label({super.key, required this.content, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: PaddingConstants.PADDING_2XS,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: content,
    );
  }
}
