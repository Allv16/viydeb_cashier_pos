import 'package:flutter/material.dart';
import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/utils/date_utils.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/payment_method_label.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_card.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_dashed_divider.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_item_row.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_summary_row.dart';

class TransactionReceiptCard extends StatelessWidget {
  final Reciept reciept;
  final VoidCallback onPrint;
  final VoidCallback? onReturn;

  const TransactionReceiptCard({
    super.key,
    required this.reciept,
    required this.onPrint,
    this.onReturn,
  });

  @override
  Widget build(BuildContext context) {
    return ReceiptCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              titleMediumText(
                reciept.invoiceNumber,
                color: Theme.of(context).primaryColor,
              ),
              verticalMargin2XS(),
              bodySmallText(
                "${parseDateTimeToTimeOnly(reciept.transactionDate)} | ${formatDateTimeToEEEEddMMMMyyyy(reciept.transactionDate)}",
                color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
              ),
              verticalMarginXS(),
              PaymentMethodLabel(paymentMethod: reciept.paymentMethod),
            ],
          ),
          verticalMarginDefault(),
          const ReceiptDashedDivider(),
          verticalMarginDefault(),
          for (final lineItem in reciept.lineItems)
            ReceiptItemRow(
              name: lineItem.productDisplayName,
              sku: lineItem.productSku,
              size: lineItem.size,
              quantity: lineItem.quantity,
              unitPrice: lineItem.priceAtPurchase,
              lineTotal: lineItem.amount,
            ),
          verticalMarginDefault(),
          const ReceiptDashedDivider(),
          verticalMarginDefault(),
          if (reciept.typedDiscount > 0) ...[
            ReceiptSummaryRow(label: "Subtotal", value: reciept.subTotal),
            ReceiptSummaryRow(
              label: "Diskon",
              value: reciept.typedDiscount,
              variant: ReceiptRowVariant.negative,
            ),
          ],
          ReceiptSummaryRow(
            label: "Total Awal",
            value: reciept.totalAmount - reciept.rounding,
          ),
          ReceiptSummaryRow(label: "Pembulatan", value: reciept.rounding),
          ReceiptSummaryRow(
            label: "Total",
            value: reciept.totalAmount,
            variant: ReceiptRowVariant.hero,
          ),
          ReceiptSummaryRow(label: "Bayar", value: reciept.amountPaid),
          if (reciept.paymentMethod == PaymentMethod.Cash)
            ReceiptSummaryRow(
              label: "Kembalian",
              value: reciept.change,
              variant: ReceiptRowVariant.negative,
            ),
          verticalMarginDefault(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              OutlinedButton.icon(
                onPressed: onPrint,
                icon: const Icon(Icons.print_outlined),
                label: bodySmallText("Print Nota"),
              ),
              horizontalMarginDefault(),
              OutlinedButton.icon(
                onPressed: onReturn,
                icon: const Icon(Icons.autorenew_outlined),
                label: bodySmallText("Ajukan Pengembalian"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
