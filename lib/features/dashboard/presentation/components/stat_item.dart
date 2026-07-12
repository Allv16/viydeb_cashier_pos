import 'package:flutter/material.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/core/constant/font_size.dart';

enum StatVariant { hero, normal, negative }

class StatItem extends StatelessWidget {
  final String value;
  final String label;
  final StatVariant variant;

  const StatItem({
    super.key,
    required this.value,
    required this.label,
    this.variant = StatVariant.normal,
  });

  Color _valueColor(BuildContext context) {
    switch (variant) {
      case StatVariant.hero:
        return Theme.of(context).primaryColor;
      case StatVariant.negative:
        return AppColors.errorSurface;
      case StatVariant.normal:
        return Theme.of(context).colorScheme.onSurface;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: TextStyle(
            color: _valueColor(context),
            fontSize: variant == StatVariant.hero
                ? FontSize.TEXT_LARGE
                : FontSize.TEXT_DEFAULT,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label.toUpperCase(),
          style: TextStyle(
            color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
            fontSize: FontSize.TEXT_2XS,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.4,
          ),
        ),
      ],
    );
  }
}
