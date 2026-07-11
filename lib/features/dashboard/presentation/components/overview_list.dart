import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/dashboard/data/repository/dashboard_repository.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/overview_item.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/overview_item_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OverviewList extends ConsumerWidget {
  const OverviewList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fetchDashboardSummaryAsync = ref.watch(fetchDashboardSummaryProvider);
    return Row(
      children: [
        //Transaction Overview Card
        Expanded(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(PaddingConstants.PADDING_DEFAULT),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  titleMediumText("Transaksi"),
                  bodySmallText(
                    "Ringkasan singkat dari transaksi yang terjadi.",
                    color: Theme.of(
                      context,
                    ).colorScheme.secondary.withOpacity(.8),
                  ),
                  verticalMarginDefault(),
                  fetchDashboardSummaryAsync.when(
                    data: (dashboardSummary) => Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        OverviewItem(
                          icon: Icon(
                            Icons.pie_chart_outline_outlined,
                            color: Theme.of(context).primaryColor,
                            size: 28,
                          ),
                          iconBackgorundColor: Theme.of(
                            context,
                          ).colorScheme.primaryContainer,
                          subtitle: "Pendapatan Total",
                          title: formartToRupiahWithSpaces(
                            dashboardSummary.data.transactionSummary.totalSales,
                          ),
                        ),
                        OverviewItem(
                          icon: Icon(
                            Icons.money_off_csred_outlined,
                            color: AppColors.errorSurface,
                            size: 28,
                          ),
                          iconBackgorundColor: AppColors.error,
                          subtitle: "Diskon Total",
                          title: formartToRupiahWithSpaces(
                            dashboardSummary
                                .data
                                .transactionSummary
                                .totalDiscount,
                          ),
                        ),
                        OverviewItem(
                          icon: Icon(
                            Icons.compare_arrows_outlined,
                            color: AppColors.success,
                            size: 28,
                          ),
                          iconBackgorundColor: AppColors.success.withOpacity(
                            .1,
                          ),
                          subtitle: "Transaksi",
                          title: dashboardSummary
                              .data
                              .transactionSummary
                              .transactionCount
                              .toString(),
                        ),
                        OverviewItem(
                          icon: Icon(
                            Icons.local_mall_outlined,
                            color: AppColors.errorSurface,
                            size: 28,
                          ),
                          iconBackgorundColor: AppColors.error.withOpacity(.4),
                          subtitle: "Barang Terjual",
                          title: dashboardSummary
                              .data
                              .transactionSummary
                              .itemSold
                              .toString(),
                        ),
                      ],
                    ),
                    loading: () => Row(
                      children: [
                        OverviewItemShimmer(
                          titleWidth: 100,
                          subtitleWidth: 100,
                        ),
                        Expanded(child: Container()),
                        OverviewItemShimmer(titleWidth: 40, subtitleWidth: 54),
                        Expanded(child: Container()),
                        OverviewItemShimmer(titleWidth: 40, subtitleWidth: 82),
                      ],
                    ),
                    error: (error, stackTrace) =>
                        Row(children: [Expanded(child: Text("Error: $error"))]),
                  ),
                ],
              ),
            ),
          ),
        ),
        horizontalMargin2XS(),

        //Expense Overview Card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(PaddingConstants.PADDING_DEFAULT),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                titleMediumText("Pengeluaran"),
                bodySmallText(
                  "Ringkasan dari pengeluaran lain-lain.",
                  color: Theme.of(
                    context,
                  ).colorScheme.secondary.withOpacity(.8),
                ),
                verticalMarginDefault(),
                fetchDashboardSummaryAsync.when(
                  data: (response) => Row(
                    children: [
                      OverviewItem(
                        icon: Icon(
                          Icons.arrow_outward_outlined,
                          color: AppColors.errorSurface,
                          size: 28,
                        ),
                        iconBackgorundColor: AppColors.error.withOpacity(.4),
                        subtitle: "Pengeluaran Total",
                        title: formartToRupiahWithSpaces(
                          response.data.expenseSummary.totalExpense,
                        ),
                      ),
                      SizedBox(width: 64),
                      OverviewItem(
                        icon: Icon(
                          Icons.assignment_outlined,
                          color: AppColors.success,
                          size: 28,
                        ),
                        iconBackgorundColor: AppColors.success.withOpacity(.1),
                        subtitle: "Pengeluaran",
                        title: response.data.expenseSummary.expenseCount
                            .toString(),
                      ),
                    ],
                  ),
                  loading: () => Row(
                    children: [
                      OverviewItemShimmer(titleWidth: 100, subtitleWidth: 100),
                      SizedBox(width: 64),
                      OverviewItemShimmer(titleWidth: 40, subtitleWidth: 72),
                    ],
                  ),
                  error: (error, stackTrace) =>
                      Row(children: [Expanded(child: Text("Error: $error"))]),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
