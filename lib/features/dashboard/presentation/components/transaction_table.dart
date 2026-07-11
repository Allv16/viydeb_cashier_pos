import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/shimmers/text_shimmer.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/routing/app_router.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/core/utils/states/empty_state.dart';
import 'package:viydeb_cashier_pos/features/dashboard/data/dto/transaction_response.dart';
import 'package:viydeb_cashier_pos/features/dashboard/data/repository/dashboard_repository.dart';
import 'package:viydeb_cashier_pos/features/dashboard/domain/transaction.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/payment_method_label.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class TransactionTable extends ConsumerWidget {
  const TransactionTable({super.key});
  final int _invoiceFlex = 35;
  final int _dateFlex = 16;
  final int _itemCountFlex = 16;
  final int _totalFlex = 20;
  final int _actionsFlex = 8;

  static const pageSize = 7;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final firstPageAsync = ref.watch(
      fetchTransactionProvider(page: 1, pageSize: pageSize),
    );
    return Column(
      children: [
        Container(
          color: Theme.of(context).primaryColorLight.withOpacity(.3),
          padding: const EdgeInsets.symmetric(
            horizontal: PaddingConstants.PADDING_DEFAULT,
            vertical: PaddingConstants.PADDING_XS,
          ),
          child: _layout(
            invoiceCol: labelMediumText("NOTA"),
            dateCol: labelMediumText("WAKTU"),
            itemCountCol: labelMediumText("ITEM"),
            totalCol: labelMediumText("TOTAL"),
            actionsCol: SizedBox.shrink(),
          ),
        ),
        firstPageAsync.when(
          loading: () => SizedBox(
            height: MediaQuery.of(context).size.height * .3,
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (error, stackTrace) => Text('Error: $error'),
          data: (response) {
            bool shouldShrinkWrap = response.pagination!.totalCount <= pageSize;
            return response.pagination!.totalCount == 0
                ? Padding(
                    padding: const EdgeInsets.all(
                      PaddingConstants.PADDING_DEFAULT,
                    ),
                    child: EmptyState(
                      title: "Daftar Transaksi Tidak Ditemukan",
                      subtitle: "Belum ada transaksi hari ini",
                    ),
                  )
                : SizedBox(
                    height: shouldShrinkWrap
                        ? null
                        : MediaQuery.of(context).size.height * .67,
                    child: ListView.builder(
                      shrinkWrap: shouldShrinkWrap,
                      physics: shouldShrinkWrap
                          ? NeverScrollableScrollPhysics()
                          : AlwaysScrollableScrollPhysics(),
                      itemCount: response.pagination!.totalCount,
                      itemBuilder: (context, index) {
                        final page = index ~/ pageSize + 1;
                        final indexInPage = index % pageSize;

                        final AsyncValue<TransactionResponse>
                        transactionResponseAsync = ref.watch(
                          fetchTransactionProvider(
                            page: page,
                            pageSize: pageSize,
                          ),
                        );

                        return transactionResponseAsync.when(
                          data: (response) {
                            if (indexInPage >= response.transactions.length) {
                              return null;
                            }
                            final transaction =
                                response.transactions[indexInPage];
                            return _item(context, transaction);
                          },
                          loading: () => Padding(
                            padding: EdgeInsets.symmetric(vertical: 1),
                            child: TextShimmer(
                              width: double.infinity,
                              height: 70,
                            ),
                          ),
                          error: (error, stackTrace) => Text('Error: $error'),
                        );
                      },
                    ),
                  );
          },
        ),
      ],
    );
  }

  Row _layout({
    required Widget invoiceCol,
    required Widget dateCol,
    required Widget itemCountCol,
    required Widget totalCol,
    required Widget actionsCol,
  }) {
    return Row(
      children: [
        Expanded(flex: _invoiceFlex, child: invoiceCol),
        Expanded(flex: _dateFlex, child: dateCol),
        Expanded(
          flex: _itemCountFlex,
          child: Container(alignment: Alignment.center, child: itemCountCol),
        ),
        Expanded(
          flex: _totalFlex,
          child: Container(alignment: Alignment.center, child: totalCol),
        ),
        Expanded(
          flex: _actionsFlex,
          child: Container(alignment: Alignment.center, child: actionsCol),
        ),
      ],
    );
  }

  Widget _item(BuildContext context, Transaction transaction) {
    return InkWell(
      onTap: () {
        context.goNamed(
          AppRouteEndpoint.transactionDetail.name,
          extra: transaction.id,
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: PaddingConstants.PADDING_DEFAULT,
          vertical: PaddingConstants.PADDING_SMALL,
        ),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              width: .8,
            ),
          ),
        ),
        child: _layout(
          invoiceCol: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              labelLargeText(
                transaction.invoiceNumber,
                color: Theme.of(context).primaryColor,
              ),
              PaymentMethodLabel(paymentMethod: transaction.paymentMethod),
            ],
          ),
          dateCol: labelLargeText(
            DateFormat.Hm().format(transaction.transactionDate),
            color: Theme.of(context).colorScheme.secondary,
          ),
          itemCountCol: bodySmallText(
            transaction.itemCount.toString(),
            color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
          ),
          totalCol: labelLargeText(
            formartToRupiahWithSpaces(transaction.totalAmount),
            color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
          ),
          actionsCol: IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.arrow_forward_ios,
              color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
              size: 20,
            ),
          ),
        ),
      ),
    );
  }
}
