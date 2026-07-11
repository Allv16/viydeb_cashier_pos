import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/utils/date_utils.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/overview_item.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/payment_method_label.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/notifier/printer_notifier.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/return_detail_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ReturnOverviewCard extends ConsumerWidget {
  final Return returnObj;
  const ReturnOverviewCard({super.key, required this.returnObj});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(PaddingConstants.PADDING_DEFAULT),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            titleMediumText("Retur Barang"),
                            horizontalMargin2XS(),
                            PaymentMethodLabel(
                              paymentMethod: returnObj.paymentMethod,
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.access_time_outlined,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.secondary.withOpacity(.8),
                                  size: 12,
                                ),
                                horizontalMargin2XS(),
                                bodySmallText(
                                  "${parseDateTimeToTimeOnly(returnObj.date)} | ${formatDateTimeToEEEEddMMMMyyyy(returnObj.date)}",
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.secondary.withOpacity(.8),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    Spacer(),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Theme.of(context).primaryColor),
                      ),
                      onPressed: () => ref
                          .read(printerNotifierProvider.notifier)
                          .printReturnReceipt(returnObj),
                      icon: Icon(Icons.print_outlined),
                      label: bodySmallText("Print Retur"),
                    ),
                  ],
                ),
                verticalMarginDefault(),
                Row(
                  children: [
                    Expanded(
                      child: OverviewItem(
                        icon: Icon(
                          Icons.shopping_cart_outlined,
                          color: Theme.of(context).primaryColor,
                          size: 22,
                        ),
                        title: formartToRupiahWithSpaces(returnObj.underpaid),
                        subtitle: "Kekurangan Pembayaran",
                        iconBackgorundColor: Theme.of(
                          context,
                        ).colorScheme.primaryContainer,
                      ),
                    ),
                    Expanded(
                      child: OverviewItem(
                        icon: Icon(
                          Icons.compare_arrows_outlined,
                          color: AppColors.warning,
                          size: 22,
                        ),
                        title: formartToRupiahWithSpaces(returnObj.deficit),
                        subtitle: "Selisih",
                        iconBackgorundColor: AppColors.warning.withOpacity(.2),
                      ),
                    ),
                    Expanded(
                      child: OverviewItem(
                        icon: Icon(
                          Icons.south_west_outlined,
                          color: Theme.of(context).primaryColor,
                          size: 22,
                        ),
                        title: formartToRupiahWithSpaces(
                          returnObj.totalReturnedValue,
                        ),
                        subtitle: "Total Barang Retur",
                        iconBackgorundColor: Theme.of(
                          context,
                        ).colorScheme.primaryContainer,
                      ),
                    ),
                    Expanded(
                      child: OverviewItem(
                        icon: Icon(
                          Icons.north_east_outlined,
                          color: AppColors.errorSurface,
                          size: 22,
                        ),
                        title: formartToRupiahWithSpaces(
                          returnObj.totalExchangeValue,
                        ),
                        subtitle: "Total Barang Tukar",
                        iconBackgorundColor: AppColors.error,
                      ),
                    ),
                  ],
                ),
                verticalMarginSmall(),
                Row(
                  children: [
                    Expanded(
                      child: OverviewItem(
                        icon: Icon(
                          Icons.attach_money_outlined,
                          color: AppColors.success,
                          size: 22,
                        ),
                        title: formartToRupiahWithSpaces(returnObj.amountPaid),
                        subtitle: "Total Pembayaran",
                        iconBackgorundColor: AppColors.success.withOpacity(.2),
                      ),
                    ),
                    Expanded(
                      child: OverviewItem(
                        icon: Icon(
                          Icons.savings_outlined,
                          color: AppColors.error,
                          size: 22,
                        ),
                        title: formartToRupiahWithSpaces(
                          returnObj.shopDiscount,
                        ),
                        subtitle: "Diskon",
                        iconBackgorundColor: AppColors.error.withOpacity(.2),
                      ),
                    ),
                    Expanded(flex: 2, child: SizedBox.shrink()),
                  ],
                ),
              ],
            ),
          ),
          verticalMarginDefault(),
          ReturnDetailTable(returnObj: returnObj),
        ],
      ),
    );
  }
}
