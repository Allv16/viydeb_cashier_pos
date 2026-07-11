import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/dashboard_icon.dart';
import 'package:flutter/material.dart';

class OverviewItem extends StatelessWidget {
  final Icon icon;
  final String title;
  final String subtitle;
  final Color iconBackgorundColor;
  final double iconSize;
  const OverviewItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.iconBackgorundColor,
    this.iconSize = 42,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        DashboardIcon(color: iconBackgorundColor, icon: icon, size: iconSize),
        horizontalMarginXS(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            titleMediumText(title),
            bodySmallText(
              subtitle,
              color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
            ),
          ],
        ),
      ],
    );
  }
}
