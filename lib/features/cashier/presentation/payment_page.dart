import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/transaction_confirmation.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/component/payment_pane.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/component/transaction_confirmation_pane.dart';
import 'package:flutter/material.dart';

class PaymentPage extends StatelessWidget {
  final TransactionConfirmation transactionConfirmation;
  const PaymentPage({super.key, required this.transactionConfirmation});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        right: PaddingConstants.PADDING_DEFAULT,
        left: PaddingConstants.PADDING_DEFAULT,
        bottom: PaddingConstants.PADDING_XS,
      ),
      child: Row(
        children: [
          Expanded(
            flex: 55,
            child: TransactionConfirmationPane(
              transactionConfirmation: transactionConfirmation,
            ),
          ),
          horizontalMarginDefault(),
          Expanded(
            flex: 45,
            child: PaymentPane(
              transactionConfirmation: transactionConfirmation,
            ),
          ),
        ],
      ),
    );
  }
}
