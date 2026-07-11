import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

Future<void> successReturnModalBuilder({
  required BuildContext context,
  required Return returnObj,
  required VoidCallback onPrint,
}) {
  TextField returnField(String value) => TextField(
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
                  "Pengembalian Barang Berhasil",
                  color: Theme.of(context).primaryColor,
                ),
              ),
              SizedBox(height: PaddingConstants.PADDING_2XL),
              titleMediumText(
                "Metode Pembayaran",
                color: Theme.of(context).colorScheme.outline,
              ),
              returnField(returnObj.paymentMethod.name),
              verticalMarginLarge(),
              titleMediumText(
                "Total Kekurangan Pembayaran",
                color: Theme.of(context).colorScheme.outline,
              ),
              returnField(formartToRupiahWithSpaces(returnObj.underpaid)),
              verticalMarginLarge(),
              titleMediumText(
                "Nominal Pembayaran",
                color: Theme.of(context).colorScheme.outline,
              ),
              returnField(formartToRupiahWithSpaces(returnObj.amountPaid)),
              verticalMarginLarge(),
              titleMediumText(
                "Nominal Kembalian",
                color: Theme.of(context).colorScheme.onSurface,
              ),
              returnField(formartToRupiah(returnObj.change)),
              SizedBox(height: PaddingConstants.PADDING_2XL),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => onPrint(),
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
