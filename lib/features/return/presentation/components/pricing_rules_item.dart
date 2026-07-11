import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/pricing_rule.dart';
import 'package:flutter/material.dart';

class PricingRulesItem extends StatelessWidget {
  final List<PricingRule> pricingRules;
  const PricingRulesItem({super.key, required this.pricingRules});

  @override
  Widget build(BuildContext context) {
    return pricingRules.length > 1
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < pricingRules.length; i++)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    // verticalMargin2XS(),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Theme.of(
                          context,
                        ).colorScheme.primaryContainer.withOpacity(.6),
                      ),
                      child: Text(
                        pricingRules[i].minimumQuantity.toString(),
                        style: Theme.of(context).textTheme.labelSmall!.copyWith(
                          fontSize: 10,
                          color: Theme.of(
                            context,
                          ).colorScheme.onPrimaryContainer.withOpacity(.6),
                        ),
                      ),
                    ),
                    horizontalMargin2XS(),
                    labelMediumText(
                      formartToRupiahWithSpaces(pricingRules[i].currentPrice),
                    ),
                    // if (i != pricingRules.length - 1) verticalMargin2XS(),
                  ],
                ),
            ],
          )
        : labelLargeText(
            formartToRupiahWithSpaces(pricingRules.first.currentPrice),
          );
  }
}
