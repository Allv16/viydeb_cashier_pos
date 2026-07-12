import 'package:flutter/material.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/stat_item.dart';

class StatRow extends StatelessWidget {
  final List<StatItem> items;

  const StatRow({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final dividerColor = Theme.of(context).colorScheme.surfaceContainerHighest;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < items.length; i++)
          Expanded(
            child: Container(
              key: ValueKey('stat-row-item-$i'),
              padding: EdgeInsets.only(
                left: i == 0 ? 0 : PaddingConstants.PADDING_DEFAULT,
              ),
              decoration: i == 0
                  ? null
                  : BoxDecoration(
                      border: Border(
                        left: BorderSide(color: dividerColor, width: .8),
                      ),
                    ),
              child: items[i],
            ),
          ),
      ],
    );
  }
}
