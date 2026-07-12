import 'package:flutter/material.dart';
import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/core/utils/date_utils.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/payment_method_label.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_card.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_dashed_divider.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_item_row.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/receipt/receipt_summary_row.dart';

class ReturnReceiptCard extends StatelessWidget {
  final Return returnObj;
  final VoidCallback onPrint;

  const ReturnReceiptCard({
    super.key,
    required this.returnObj,
    required this.onPrint,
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
                "RETUR  ${returnObj.invoiceNumber}",
                color: Theme.of(context).primaryColor,
              ),
              verticalMargin2XS(),
              bodySmallText(
                "${parseDateTimeToTimeOnly(returnObj.date)} | ${formatDateTimeToEEEEddMMMMyyyy(returnObj.date)}",
                color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
              ),
              verticalMarginXS(),
              PaymentMethodLabel(paymentMethod: returnObj.paymentMethod),
            ],
          ),
          verticalMarginDefault(),
          const ReceiptDashedDivider(),
          verticalMarginDefault(),
          if (returnObj.returnLineItems.isNotEmpty) ...[
            labelMediumText("DIKEMBALIKAN", color: AppColors.kSecondary),
            verticalMarginXS(),
            for (final item in returnObj.returnLineItems)
              ReceiptItemRow(
                name: item.productDisplayName,
                sku: item.productSku,
                size: item.size ?? "-",
                quantity: item.returnedQuantity,
                unitPrice: item.priceAtPurchase,
                lineTotal: item.subTotal,
              ),
            if (returnObj.returnLineItems.length > 1)
              ReceiptSummaryRow(
                label: "Total Retur",
                value: returnObj.totalReturnedValue,
                variant: ReceiptRowVariant.small,
              ),
            verticalMarginDefault(),
          ],
          if (returnObj.exchangeItems.isNotEmpty) ...[
            labelMediumText("DITUKAR", color: AppColors.kSecondary),
            verticalMarginXS(),
            for (final item in returnObj.exchangeItems)
              ReceiptItemRow(
                name: item.productDisplayName,
                sku: item.productSku,
                size: item.size ?? "-",
                quantity: item.quantity,
                unitPrice: item.price,
                lineTotal: item.subTotal,
              ),
            if (returnObj.exchangeItems.length > 1)
              ReceiptSummaryRow(
                label: "Total Tukar",
                value: returnObj.totalExchangeValue,
                variant: ReceiptRowVariant.small,
              ),
            verticalMarginDefault(),
          ],
          const ReceiptDashedDivider(),
          verticalMarginDefault(),
          ReceiptSummaryRow(
            label: "Selisih",
            value: returnObj.deficit,
            variant: ReceiptRowVariant.negative,
          ),
          if (returnObj.shopDiscount > 0)
            ReceiptSummaryRow(
              label: "Diskon",
              value: returnObj.shopDiscount,
              variant: ReceiptRowVariant.negative,
            ),
          ReceiptSummaryRow(
            label: "Kekurangan Awal",
            value: returnObj.underpaid - returnObj.rounding,
          ),
          ReceiptSummaryRow(label: "Pembulatan", value: returnObj.rounding),
          ReceiptSummaryRow(
            label: "Kekurangan",
            value: returnObj.underpaid,
            variant: ReceiptRowVariant.hero,
          ),
          ReceiptSummaryRow(label: "Bayar", value: returnObj.amountPaid),
          if (returnObj.paymentMethod == PaymentMethod.Cash)
            ReceiptSummaryRow(
              label: "Kembalian",
              value: returnObj.change,
              variant: ReceiptRowVariant.negative,
            ),
          verticalMarginDefault(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              OutlinedButton.icon(
                onPressed: onPrint,
                icon: const Icon(Icons.print_outlined),
                label: bodySmallText("Print Retur"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
