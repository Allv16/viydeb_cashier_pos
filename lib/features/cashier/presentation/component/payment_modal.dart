import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/notifier/printer_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

Future<void> paymentModalBuilder(
  BuildContext context,
  WidgetRef ref,
  Reciept reciept,
) {
  TextField recieptField(String value) => TextField(
    readOnly: true,
    canRequestFocus: false,
    controller: TextEditingController(text: value),
    decoration: InputDecoration(
      border: UnderlineInputBorder(),
      contentPadding: EdgeInsets.only(bottom: 0),
    ),
  );

  return showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        child: Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width / 2.5,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: PaddingConstants.PADDING_LARGE,
            vertical: PaddingConstants.PADDING_2XL,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: titleLargeText(
                  "Pembayaran Berhasil",
                  color: Theme.of(context).primaryColor,
                ),
              ),
              SizedBox(height: PaddingConstants.PADDING_2XL),
              titleMediumText(
                "Metode Pembayaran",
                color: Theme.of(context).colorScheme.outline,
              ),
              recieptField(reciept.paymentMethod.name),
              verticalMarginLarge(),
              titleMediumText(
                "Total Penjualan",
                color: Theme.of(context).colorScheme.outline,
              ),
              recieptField(formartToRupiahWithSpaces(reciept.totalAmount)),
              verticalMarginLarge(),
              titleMediumText(
                "Nominal Pembayaran",
                color: Theme.of(context).colorScheme.outline,
              ),
              recieptField(formartToRupiahWithSpaces(reciept.amountPaid)),
              verticalMarginLarge(),
              titleMediumText(
                "Nominal Kembalian",
                color: Theme.of(context).colorScheme.onSurface,
              ),
              recieptField(formartToRupiah(reciept.change)),
              SizedBox(height: PaddingConstants.PADDING_2XL),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => ref
                          .read(printerNotifierProvider.notifier)
                          .printReceipt(reciept),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.print_outlined, size: 16),
                          horizontalMargin2XS(),
                          labelLargeText("Print"),
                        ],
                      ),
                    ),
                  ),
                  horizontalMarginDefault(),
                  Expanded(
                    child: FilledButton(
                      onPressed: () {
                        context.pop();
                      },
                      child: labelLargeText("Selesai"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
