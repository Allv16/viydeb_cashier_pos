import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:flutter/material.dart';

class PaymentMethodLabel extends StatelessWidget {
  final PaymentMethod paymentMethod;
  const PaymentMethodLabel({super.key, required this.paymentMethod});

  @override
  Widget build(BuildContext context) {
    switch (paymentMethod) {
      case PaymentMethod.Cash:
        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: PaddingConstants.PADDING_2XS,
          ),
          decoration: BoxDecoration(
            color: AppColors.success.withOpacity(0.1),
            borderRadius: BorderRadius.circular(4),
          ),
          child: bodySmallText(
            paymentMethodToString(paymentMethod),
            color: AppColors.success,
          ),
        );
      case PaymentMethod.BankTransfer:
        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: PaddingConstants.PADDING_2XS,
          ),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(4),
          ),
          child: bodySmallText(
            paymentMethodToString(paymentMethod),
            color: Theme.of(context).colorScheme.primary,
          ),
        );
      case PaymentMethod.Qris:
        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: PaddingConstants.PADDING_2XS,
          ),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(4),
          ),
          child: bodySmallText(
            paymentMethodToString(paymentMethod),
            color: Theme.of(context).colorScheme.primary,
          ),
        );
      default:
        return Container();
    }
  }
}
