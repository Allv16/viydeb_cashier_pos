import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/dashboard/data/repository/dashboard_repository.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/stat_item.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/stat_item_shimmer.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/stat_row.dart';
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
                    data: (dashboardSummary) => StatRow(
                      items: [
                        StatItem(
                          value: formartToRupiahWithSpaces(
                            dashboardSummary.data.transactionSummary.totalSales,
                          ),
                          label: "Pendapatan Total",
                          variant: StatVariant.hero,
                        ),
                        StatItem(
                          value: formartToRupiahWithSpaces(
                            dashboardSummary
                                .data
                                .transactionSummary
                                .totalDiscount,
                          ),
                          label: "Diskon Total",
                          variant: StatVariant.negative,
                        ),
                        StatItem(
                          value: dashboardSummary
                              .data
                              .transactionSummary
                              .transactionCount
                              .toString(),
                          label: "Transaksi",
                        ),
                        StatItem(
                          value: dashboardSummary
                              .data
                              .transactionSummary
                              .itemSold
                              .toString(),
                          label: "Barang Terjual",
                        ),
                      ],
                    ),
                    loading: () => Row(
                      children: [
                        Expanded(child: StatItemShimmer(valueWidth: 100, labelWidth: 90)),
                        Expanded(child: StatItemShimmer(valueWidth: 40, labelWidth: 54)),
                        Expanded(child: StatItemShimmer(valueWidth: 40, labelWidth: 82)),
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
        Expanded(
          child: Card(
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
                    data: (response) => StatRow(
                      items: [
                        StatItem(
                          value: formartToRupiahWithSpaces(
                            response.data.expenseSummary.totalExpense,
                          ),
                          label: "Pengeluaran Total",
                          variant: StatVariant.hero,
                        ),
                        StatItem(
                          value: response.data.expenseSummary.expenseCount
                              .toString(),
                          label: "Pengeluaran",
                        ),
                      ],
                    ),
                    loading: () => Row(
                      children: [
                        Expanded(child: StatItemShimmer(valueWidth: 100, labelWidth: 100)),
                        Expanded(child: StatItemShimmer(valueWidth: 40, labelWidth: 72)),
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
      ],
    );
  }
}
