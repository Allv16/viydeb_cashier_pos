import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/common/widgets/shimmers/block_shimmer.dart';
import 'package:viydeb_cashier_pos/common/widgets/shimmers/text_shimmer.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/constant/radius_constant.dart';
import 'package:viydeb_cashier_pos/core/routing/app_router.dart';
import 'package:viydeb_cashier_pos/core/utils/states/error_state.dart';
import 'package:viydeb_cashier_pos/features/cashier/data/repository/transaction_repository.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/label.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/overview_item_shimmer.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/notifier/printer_notifier.dart';

import 'package:viydeb_cashier_pos/features/transaction/presentation/components/return_overview_card.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/transaction_detail_overview_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class TransactionDetailPage extends ConsumerWidget {
  final String transactionId;
  const TransactionDetailPage({super.key, required this.transactionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var fetchTransactionDetailAsync = ref.watch(
      getTransactionByIdProvider(transactionId: transactionId),
    );
    return ListView(
      padding: const EdgeInsets.symmetric(
        horizontal: PaddingConstants.PADDING_DEFAULT,
        vertical: PaddingConstants.PADDING_SMALL,
      ),
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        AppBar(
          backgroundColor: Colors.transparent,
          scrolledUnderElevation: 0,
          leading: IconButton(
            onPressed: () {
              context.pop();
            },
            icon: Icon(Icons.arrow_back, color: Theme.of(context).primaryColor),
          ),
        ),
        fetchTransactionDetailAsync.when(
          data: (transactionDetail) => _header(
            context,
            recipt: transactionDetail.reciept,
            onPrintReciept: () => ref
                .read(printerNotifierProvider.notifier)
                .printReceipt(transactionDetail.reciept),
          ),
          loading: () => _headerLoadingState(),
          error: (error, stackTrace) => SizedBox.shrink(),
        ),
        verticalMarginSmall(),
        fetchTransactionDetailAsync.when(
          data: (transactionDetail) => Column(
            children: [
              TransactionDetailCard(
                reciept: transactionDetail.reciept,
                lineItems: transactionDetail.reciept.lineItems,
                onPrint: () => ref
                    .read(printerNotifierProvider.notifier)
                    .printReceipt(transactionDetail.reciept),
              ),
              verticalMarginSmall(),
              transactionDetail.reciept.returnData != null
                  ? ReturnOverviewCard(
                      returnObj: transactionDetail.reciept.returnData!,
                    )
                  : SizedBox.shrink(),
            ],
          ),
          loading: () => _loadingState(),
          error: (error, stackTrace) => ErrorState(
            error: error,
            onRetry: () => ref.invalidate(
              getTransactionByIdProvider(transactionId: transactionId),
            ),
          ),
        ),
      ],
    );
  }

  Widget _header(
    BuildContext context, {
    required Reciept recipt,
    required VoidCallback onPrintReciept,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          children: [
            titleLargeText(
              "#${recipt.invoiceNumber}",
              color: Theme.of(context).primaryColor,
            ),
            horizontalMarginXS(),
            recipt.returnData != null
                ? Label(
                    content: bodyMediumText(
                      "Diretur",
                      color: Theme.of(context).colorScheme.onPrimaryFixed,
                    ),
                    color: Theme.of(context).colorScheme.primaryFixed,
                  )
                : SizedBox.shrink(),
          ],
        ),
        OutlinedButton(
          onPressed: recipt.returnData != null
              ? null
              : () => context.goNamed(
                  AppRouteEndpoint.returnItem.name,
                  extra: recipt,
                ),
          child: Row(
            children: [
              Icon(Icons.autorenew_outlined, size: 20),
              horizontalMargin2XS(),
              labelLargeText("Ajukan Pengembalian"),
            ],
          ),
        ),
      ],
    );
  }

  Widget _headerLoadingState() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextShimmer(width: 220),
            verticalMargin2XS(),
            TextShimmer(width: 180, height: 15),
          ],
        ),
        Row(
          children: [
            BlockShimmer(
              width: 210,
              height: 40,
              radius: RadiusConstants.RADIUS_2XL,
            ),
            horizontalMarginDefault(),
            BlockShimmer(
              width: 140,
              height: 40,
              radius: RadiusConstants.RADIUS_2XL,
            ),
          ],
        ),
      ],
    );
  }

  Widget _loadingState() {
    return Card(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(PaddingConstants.PADDING_DEFAULT),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextShimmer(width: 100),
                verticalMargin2XS(),
                Row(
                  children: [
                    TextShimmer(width: 50, height: 16),
                    horizontalMargin2XS(),
                    TextShimmer(width: 100, height: 16),
                  ],
                ),
                verticalMarginDefault(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: OverviewItemShimmer(
                        titleWidth: 100,
                        subtitleWidth: 50,
                      ),
                    ),
                    Expanded(
                      child: OverviewItemShimmer(
                        titleWidth: 100,
                        subtitleWidth: 50,
                      ),
                    ),
                    Expanded(
                      child: OverviewItemShimmer(
                        titleWidth: 100,
                        subtitleWidth: 80,
                      ),
                    ),
                    Expanded(
                      child: OverviewItemShimmer(
                        titleWidth: 40,
                        subtitleWidth: 70,
                      ),
                    ),
                    Expanded(
                      child: OverviewItemShimmer(
                        titleWidth: 40,
                        subtitleWidth: 70,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          verticalMarginLarge(),
          ListView(
            shrinkWrap: true,
            children: [
              BlockShimmer(height: 50),
              verticalMargin2XS(),
              BlockShimmer(height: 50),
              verticalMargin2XS(),
              BlockShimmer(height: 50),
            ],
          ),
        ],
      ),
    );
  }
}
