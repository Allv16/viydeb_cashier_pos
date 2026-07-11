import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/utils/date_utils.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept_line_items.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/overview_item.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/payment_method_label.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/transaction_detail_table.dart';
import 'package:flutter/material.dart';

class TransactionDetailCard extends StatelessWidget {
  const TransactionDetailCard({
    super.key,
    required this.reciept,
    required this.lineItems,
    required this.onPrint,
  });
  final Reciept reciept;
  final List<RecieptLineItems> lineItems;
  final VoidCallback onPrint;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(PaddingConstants.PADDING_DEFAULT),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            titleMediumText("Transaksi"),
                            horizontalMargin2XS(),
                            PaymentMethodLabel(
                              paymentMethod: reciept.paymentMethod,
                            ),
                          ],
                        ),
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
                              "${parseDateTimeToTimeOnly(reciept.transactionDate)} | ${formatDateTimeToEEEEddMMMMyyyy(reciept.transactionDate)}",
                              color: Theme.of(
                                context,
                              ).colorScheme.secondary.withOpacity(.8),
                            ),
                          ],
                        ),
                      ],
                    ),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Theme.of(context).primaryColor),
                      ),
                      onPressed: onPrint,
                      icon: Icon(Icons.print_outlined),
                      label: bodySmallText("Print Nota"),
                    ),
                  ],
                ),
                verticalMarginDefault(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: OverviewItem(
                        icon: Icon(
                          Icons.shopping_cart_outlined,
                          size: 22,
                          color: Theme.of(context).primaryColor,
                        ),
                        title: formartToRupiahWithSpaces(reciept.totalAmount),
                        subtitle: "Total Belanja",
                        iconBackgorundColor: Theme.of(
                          context,
                        ).colorScheme.primaryContainer,
                      ),
                    ),
                    Expanded(
                      child: OverviewItem(
                        icon: Icon(
                          Icons.sync_alt_outlined,
                          size: 22,
                          color: Theme.of(context).primaryColor,
                        ),
                        title: formartToRupiahWithSpaces(reciept.rounding),
                        subtitle: "Pembulatan",
                        iconBackgorundColor: Theme.of(
                          context,
                        ).colorScheme.primaryContainer,
                      ),
                    ),
                    Expanded(
                      child: OverviewItem(
                        icon: Icon(
                          Icons.local_atm_outlined,
                          size: 22,
                          color: AppColors.errorSurface,
                        ),
                        title: formartToRupiahWithSpaces(reciept.change),
                        subtitle: "Kembalian",
                        iconBackgorundColor: AppColors.error,
                      ),
                    ),
                    Expanded(
                      child: OverviewItem(
                        icon: Icon(
                          Icons.attach_money_outlined,
                          size: 22,
                          color: AppColors.success,
                        ),
                        title: formartToRupiahWithSpaces(reciept.amountPaid),
                        subtitle: "Total Pembayaran",
                        iconBackgorundColor: AppColors.success.withOpacity(.1),
                      ),
                    ),
                    Expanded(
                      child: OverviewItem(
                        icon: Icon(
                          Icons.local_mall_outlined,
                          size: 22,
                          color: Theme.of(context).primaryColor,
                        ),
                        title: reciept.lineItems.length.toString(),
                        subtitle: "Item",
                        iconBackgorundColor: Theme.of(
                          context,
                        ).colorScheme.primaryContainer,
                      ),
                    ),
                    Expanded(
                      child: OverviewItem(
                        icon: Icon(
                          Icons.category_outlined,
                          size: 22,
                          color: AppColors.warning,
                        ),
                        title: reciept.lineItems
                            .map((e) => e.quantity)
                            .reduce((value, element) => value + element)
                            .toString(),
                        subtitle: "Varian",
                        iconBackgorundColor: AppColors.warning.withOpacity(.2),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          verticalMarginDefault(),
          TransactionDetailTable(lineItems: lineItems),
        ],
      ),
    );
  }
}
