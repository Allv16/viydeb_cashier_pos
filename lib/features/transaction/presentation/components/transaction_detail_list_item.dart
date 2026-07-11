import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept_line_items.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/components/transaction_detail_table.dart';
import 'package:flutter/material.dart';

class TransactionDetailListItem extends StatelessWidget {
  const TransactionDetailListItem({super.key, required this.lineItems});
  final List<RecieptLineItems> lineItems;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.only(top: PaddingConstants.PADDING_DEFAULT),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: PaddingConstants.PADDING_DEFAULT,
                right: PaddingConstants.PADDING_DEFAULT,
                top: PaddingConstants.PADDING_XS,
              ),
              child: titleMediumText("Detail Transaksi"),
            ),
            verticalMarginDefault(),
            TransactionDetailTable(lineItems: lineItems),
          ],
        ),
      ),
    );
  }
}
