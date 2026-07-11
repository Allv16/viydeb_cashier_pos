import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return_confirmation.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/components/return_confirmation_pane.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/components/return_payment_pane.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ReturnPaymentPage extends ConsumerWidget {
  final String invoiceNumber;
  final ReturnConfirmation returnConfirmation;
  final String transactionId;
  const ReturnPaymentPage({
    super.key,
    required this.returnConfirmation,
    required this.invoiceNumber,
    required this.transactionId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.only(
        right: PaddingConstants.PADDING_DEFAULT,
        left: PaddingConstants.PADDING_DEFAULT,
        bottom: PaddingConstants.PADDING_XS,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //Return Confirmation
          Expanded(
            flex: 55,
            child: ReturnConfirmationPane(
              invoiceNumber: invoiceNumber,
              returnConfirmation: returnConfirmation,
            ),
          ),
          horizontalMarginDefault(),
          Expanded(
            flex: 45,
            child: ReturnPaymentPane(
              onBack: () => context.pop(),
              returnConfirmation: returnConfirmation,
              transactionId: transactionId,
            ),
          ),
        ],
      ),
    );
  }
}
