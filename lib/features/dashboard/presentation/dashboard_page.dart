import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/utils/app_extension.dart';
import 'package:viydeb_cashier_pos/core/utils/date_utils.dart';
import 'package:viydeb_cashier_pos/core/utils/states/error_state.dart';
import 'package:viydeb_cashier_pos/features/dashboard/data/repository/dashboard_repository.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/overview_list2.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/overview_list.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/notifier/printer_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var dashboardSummaryAsync = ref.watch(fetchDashboardSummaryProvider);
    var transactionAsync = ref.watch(
      fetchTransactionProvider(page: 1, pageSize: 4),
    );
    var lastTransactionAsync = ref.watch(fetchLastTransactionProvider);

    ref.listen(
      fetchDashboardSummaryProvider,
      (_, state) => state.showSnackbarOnError(context),
    );
    ref.listen(
      fetchLastTransactionProvider,
      (_, state) => state.showSnackbarOnError(context),
    );

    void onPrintDailyReport() {
      var dashboardSummary = ref.refresh(fetchDashboardSummaryProvider);
      dashboardSummary.whenData(
        (value) => ref
            .read(printerNotifierProvider.notifier)
            .printDailyReport(value.data),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(fetchDashboardSummaryProvider);
        ref.invalidate(fetchTransactionProvider);
        ref.invalidate(fetchLastTransactionProvider);

        await ref.read(fetchDashboardSummaryProvider.future);
        await ref.read(fetchTransactionProvider(page: 1, pageSize: 4).future);
        await ref.read(fetchLastTransactionProvider.future);
      },
      child:
          dashboardSummaryAsync.hasError ||
              transactionAsync.hasError ||
              lastTransactionAsync.hasError
          ? ErrorState(
              error:
                  dashboardSummaryAsync.error ??
                  transactionAsync.error ??
                  lastTransactionAsync.error!,
              onRetry: () {
                ref.invalidate(fetchDashboardSummaryProvider);
                ref.invalidate(fetchTransactionProvider);
                ref.invalidate(fetchLastTransactionProvider);
              },
            )
          : ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.only(
                top: PaddingConstants.PADDING_SMALL,
                bottom: PaddingConstants.PADDING_SMALL,
                right: PaddingConstants.PADDING_SMALL,
              ),
              children: [
                _header(context, ref, onPrintDailyReport),
                verticalMargin2XS(),
                OverviewList(),
                verticalMargin2XS(),
                Overviewlist2(),
              ],
            ),
    );
  }

  Row _header(
    BuildContext context,
    WidgetRef ref,
    VoidCallback onPrintDailyReport,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        OutlinedButton.icon(
          onPressed: ref.watch(fetchDashboardSummaryProvider).isLoading
              ? null
              : onPrintDailyReport,
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: Theme.of(context).primaryColor),
          ),
          label: labelLargeText("Print Laporan Harian"),
          icon: Icon(Icons.print_outlined, size: 20),
        ),
        Row(
          children: [
            Icon(Icons.calendar_today_outlined, size: 16),
            horizontalMarginXS(),
            titleMediumText(formatDateTimeToEEEEddMMMMyyyy(DateTime.now())),
          ],
        ),
      ],
    );
  }
}
