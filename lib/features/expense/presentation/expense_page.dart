import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/common/widgets/shimmers/block_shimmer.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/constant/radius_constant.dart';
import 'package:viydeb_cashier_pos/core/utils/date_utils.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/core/utils/states/empty_state.dart';
import 'package:viydeb_cashier_pos/core/utils/states/error_state.dart';
import 'package:viydeb_cashier_pos/features/expense/data/repository/expense_repository.dart';
import 'package:viydeb_cashier_pos/features/expense/domain/expense.dart';
import 'package:viydeb_cashier_pos/features/expense/presentation/component/expense_create_modal.dart';
import 'package:viydeb_cashier_pos/features/expense/presentation/component/expense_list_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ExpensePage extends ConsumerWidget {
  const ExpensePage({super.key});

  static const _indexFlex = 1;
  static const _dateFlex = 2;
  static const _purposeFlex = 5;
  static const _amountFlex = 2;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var fetchExpenseAsync = ref.watch(fetchExpensesProvider);

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(fetchExpensesProvider);
        try {
          await ref.read(fetchExpensesProvider.future);
        } catch (e) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(e.toString())));
        }
      },
      child: Padding(
        padding: const EdgeInsets.only(
          right: PaddingConstants.PADDING_2XL,
          left: PaddingConstants.PADDING_2XL,
          top: PaddingConstants.PADDING_2XL,
        ),
        child: Column(
          children: [
            titleLargeText(
              "Pengeluaran",
              color: Theme.of(context).primaryColor,
            ),
            verticalMarginDefault(),
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).canvasColor,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(RadiusConstants.RADIUS_XS),
                        bottomLeft: Radius.circular(RadiusConstants.RADIUS_XS),
                      ),
                      border: Border.fromBorderSide(
                        BorderSide(
                          color: Theme.of(context).primaryColor.withOpacity(.8),
                        ),
                      ),
                    ),
                    height: 80,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: PaddingConstants.PADDING_DEFAULT,
                        vertical: PaddingConstants.PADDING_DEFAULT,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.date_range,
                            color: Theme.of(context).primaryColor,
                            size: 32,
                          ),
                          horizontalMarginXS(),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              titleMediumText(
                                "Hari Ini",
                                color: Theme.of(context).primaryColor,
                              ),
                              labelMediumText(
                                formatDateTimeToEEEEddMMMMyyyy(DateTime.now()),
                                color: Theme.of(
                                  context,
                                ).primaryColor.withOpacity(.8),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 4,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).canvasColor,
                      border: Border.symmetric(
                        horizontal: BorderSide(
                          color: Theme.of(context).primaryColor.withOpacity(.8),
                        ),
                      ),
                    ),
                    height: 80,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: PaddingConstants.PADDING_DEFAULT,
                        vertical: PaddingConstants.PADDING_DEFAULT,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          fetchExpenseAsync.isLoading
                              ? BlockShimmer(height: 24, width: 50)
                              : Text(
                                  fetchExpenseAsync.hasError
                                      ? "-"
                                      : fetchExpenseAsync.value!.expenses.length
                                            .toString(),
                                  style: TextStyle(
                                    color: Theme.of(context).primaryColor,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                          labelMediumText(
                            "Jumlah Pengeluaran",
                            color: Theme.of(
                              context,
                            ).primaryColor.withOpacity(.6),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 4,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).canvasColor,
                      border: Border.all(
                        color: Theme.of(context).primaryColor.withOpacity(.8),
                      ),
                    ),
                    height: 80,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: PaddingConstants.PADDING_DEFAULT,
                        vertical: PaddingConstants.PADDING_DEFAULT,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              labelMediumText(
                                "Rp ",
                                color: Theme.of(context).primaryColor,
                              ),
                              fetchExpenseAsync.isLoading
                                  ? BlockShimmer(height: 24, width: 100)
                                  : Text(
                                      fetchExpenseAsync.hasError
                                          ? "-"
                                          : formatDoubleToCurrency(
                                              fetchExpenseAsync
                                                      .value!
                                                      .expenses
                                                      .isEmpty
                                                  ? 0
                                                  : fetchExpenseAsync
                                                        .value!
                                                        .expenses
                                                        .map((e) => e.amount)
                                                        .reduce(
                                                          (a, b) => a + b,
                                                        ),
                                            ),
                                      style: TextStyle(
                                        color: Theme.of(context).primaryColor,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                            ],
                          ),
                          labelMediumText(
                            "Total Pengeluaran",
                            color: Theme.of(
                              context,
                            ).primaryColor.withOpacity(.6),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: InkWell(
                    onTap:
                        fetchExpenseAsync.hasError ||
                            fetchExpenseAsync.isLoading
                        ? null
                        : () async {
                            await createExpenseModalBuilder(context, ref);
                          },
                    child: Ink(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(RadiusConstants.RADIUS_XS),
                          bottomRight: Radius.circular(
                            RadiusConstants.RADIUS_XS,
                          ),
                        ),
                        color: Theme.of(context).primaryColor,
                      ),
                      height: 80,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.transparent,
                              border: Border.all(
                                color: Theme.of(context).canvasColor,
                                width: 2,
                              ),
                            ),
                            child: Icon(
                              Icons.add_outlined,
                              color: Colors.white,
                              size: 32,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            verticalMarginDefault(),
            // Expense Header
            fetchExpenseAsync.isLoading
                ? BlockShimmer(height: 56)
                : fetchExpenseAsync.hasError
                ? SizedBox.shrink()
                : fetchExpenseAsync.value!.expenses.isNotEmpty
                ? Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor.withOpacity(.7),
                      borderRadius: BorderRadius.circular(
                        RadiusConstants.RADIUS_XS,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(
                        PaddingConstants.PADDING_DEFAULT,
                      ),
                      child: Column(
                        children: [
                          _expenseLayout(
                            indexCol: titleMediumText(
                              "No.",
                              color: Theme.of(context).canvasColor,
                            ),
                            dateCol: titleMediumText(
                              "Tanggal",
                              color: Theme.of(context).canvasColor,
                            ),
                            purposeCol: titleMediumText(
                              "Tujuan Pengeluaran",
                              color: Theme.of(context).canvasColor,
                            ),
                            amountCol: titleMediumText(
                              "Jumlah",
                              color: Theme.of(context).canvasColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : SizedBox.shrink(),
            verticalMarginXS(),
            // Expense List
            Expanded(
              child: fetchExpenseAsync.when(
                error: (error, stack) => Center(
                  child: ErrorState(
                    error: error,
                    onRetry: () => ref.invalidate(fetchExpensesProvider),
                  ),
                ),
                loading: () => Center(child: ExpenseListShimmer()),
                data: (response) {
                  var expenses = response.expenses;
                  if (expenses.isEmpty) {
                    return EmptyState(
                      title: "Tidak ada pengeluaran",
                      subtitle: "Tambahkan pengeluaran baru",
                    );
                  }
                  return ListView.builder(
                    itemCount: expenses.length,
                    itemBuilder: (context, index) {
                      var expense = expenses[index];
                      return _expenseItem(
                        context,
                        expense: expense,
                        index: index,
                        lastIndex: 0,
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Row _expenseLayout({
    required Widget indexCol,
    required Widget dateCol,
    required Widget purposeCol,
    required Widget amountCol,
  }) {
    return Row(
      children: [
        Expanded(
          flex: _indexFlex,
          child: Container(child: indexCol),
        ),
        Expanded(
          flex: _dateFlex,
          child: Container(child: dateCol),
        ),
        Expanded(
          flex: _purposeFlex,
          child: Container(child: purposeCol),
        ),
        Expanded(
          flex: _amountFlex,
          child: Container(alignment: Alignment.center, child: amountCol),
        ),
      ],
    );
  }

  Widget _expenseItem(
    BuildContext context, {
    required Expense expense,
    required int index,
    required int lastIndex,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: PaddingConstants.PADDING_DEFAULT,
        vertical: PaddingConstants.PADDING_DEFAULT,
      ),
      decoration: BoxDecoration(
        color: index.isOdd
            ? Theme.of(context).colorScheme.surfaceContainerLow
            : Theme.of(context).colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(index == 0 ? RadiusConstants.RADIUS_XS : 0),
          bottom: Radius.circular(
            index == lastIndex ? RadiusConstants.RADIUS_XS : 0,
          ),
        ),
      ),
      child: _expenseLayout(
        indexCol: labelLargeText("#${index + 1}"),
        dateCol: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            labelLargeText(formatDateTimeToTime(expense.date)),
            labelMediumText(
              convertStringAndFormatDateToIndonesian(expense.date),
              color: Theme.of(context).colorScheme.onSurface.withOpacity(.5),
            ),
          ],
        ),
        purposeCol: bodyMediumText(expense.reason),
        amountCol: labelLargeText(formartToRupiahWithSpaces(expense.amount)),
      ),
    );
  }
}
