import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/common/widgets/shimmers/block_shimmer.dart';
import 'package:viydeb_cashier_pos/common/widgets/shimmers/text_shimmer.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/routing/app_router.dart';
import 'package:viydeb_cashier_pos/core/utils/states/error_state.dart';
import 'package:viydeb_cashier_pos/features/cashier/data/repository/transaction_repository.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/notifier/printer_notifier.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/return_receipt_card.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/transaction_receipt_card.dart';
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
          data: (transactionDetail) => Column(
            children: [
              TransactionReceiptCard(
                reciept: transactionDetail.reciept,
                onPrint: () => ref
                    .read(printerNotifierProvider.notifier)
                    .printReceipt(transactionDetail.reciept),
                onReturn: transactionDetail.reciept.returnData != null
                    ? null
                    : () => context.goNamed(
                        AppRouteEndpoint.returnItem.name,
                        extra: transactionDetail.reciept,
                      ),
              ),
              if (transactionDetail.reciept.returnData != null) ...[
                verticalMarginSmall(),
                ReturnReceiptCard(
                  returnObj: transactionDetail.reciept.returnData!,
                  onPrint: () => ref
                      .read(printerNotifierProvider.notifier)
                      .printReturnReceipt(transactionDetail.reciept.returnData!),
                ),
              ],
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

  Widget _loadingState() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(PaddingConstants.PADDING_LARGE),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextShimmer(width: 160),
            verticalMargin2XS(),
            TextShimmer(width: 200, height: 14),
            verticalMarginDefault(),
            BlockShimmer(height: 1),
            verticalMarginDefault(),
            BlockShimmer(height: 20),
            verticalMargin2XS(),
            BlockShimmer(height: 20),
            verticalMargin2XS(),
            BlockShimmer(height: 20),
            verticalMarginDefault(),
            BlockShimmer(height: 1),
            verticalMarginDefault(),
            BlockShimmer(height: 20, width: 220),
            verticalMargin2XS(),
            BlockShimmer(height: 20, width: 220),
            verticalMargin2XS(),
            BlockShimmer(height: 24, width: 220),
          ],
        ),
      ),
    );
  }
}
