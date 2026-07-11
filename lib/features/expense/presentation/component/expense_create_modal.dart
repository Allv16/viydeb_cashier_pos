import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/progress_indicator/progress_indicator.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/expense/data/repository/expense_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> createExpenseModalBuilder(BuildContext context, WidgetRef ref) {
  final TextEditingController expenseNameController = TextEditingController();
  final TextEditingController expenseAmountController = TextEditingController(
    text: currencyFormatter.formatDouble(0),
  );
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      bool isLoading = false;
      return StatefulBuilder(
        builder: (context, setState) {
          return Dialog(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width / 2.5,
              ),
              padding: EdgeInsets.symmetric(
                horizontal: PaddingConstants.PADDING_LARGE,
                vertical: PaddingConstants.PADDING_2XL,
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: titleLargeText(
                          "Tambah Pengeluaran",
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                      SizedBox(height: PaddingConstants.PADDING_2XL),
                      titleMediumText(
                        "Tujuan Pengeluaran",
                        color: Theme.of(context).colorScheme.outline,
                      ),
                      TextFormField(
                        controller: expenseNameController,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Nama pengeluaran tidak boleh kosong";
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          border: UnderlineInputBorder(),
                          contentPadding: EdgeInsets.only(bottom: 0),
                          hintText: "Contoh: Belanja Bulanan",
                          hintStyle: Theme.of(context).textTheme.labelSmall!
                              .copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.outline.withOpacity(0.5),
                              ),
                        ),
                        keyboardType: TextInputType.text,
                      ),
                      verticalMarginLarge(),
                      titleMediumText(
                        "Jumlah Pengeluaran",
                        color: Theme.of(context).colorScheme.outline,
                      ),
                      TextFormField(
                        controller: expenseAmountController,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Jumlah pengeluaran tidak boleh kosong";
                          }
                          if (currencyFormatter.getDouble() < 1) {
                            return "Jumlah pengeluaran tidak boleh kurang dari 1";
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          border: UnderlineInputBorder(),
                          contentPadding: EdgeInsets.only(bottom: 0),
                        ),
                        keyboardType: TextInputType.number,
                        inputFormatters: [currencyFormatter],
                      ),
                      verticalMarginDefault(),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.arrow_back_outlined, size: 16),
                                  horizontalMargin2XS(),
                                  titleMediumText("Batal"),
                                ],
                              ),
                            ),
                          ),
                          horizontalMarginMedium(),
                          Expanded(
                            child: FilledButton(
                              onPressed: () async {
                                if (formKey.currentState!.validate()) {
                                  setState(() {
                                    isLoading = true;
                                  });
                                  await ref
                                      .read(expenseRepositoryProvider)
                                      .createExpense(
                                        reason:
                                            expenseNameController.value.text,
                                        amount: currencyFormatter.getDouble(),
                                      );
                                  ref.invalidate(fetchExpensesProvider);
                                  Navigator.of(context).pop();
                                }
                              },
                              child: isLoading
                                  ? CustomProgressIndicator(
                                      size: 16,
                                      color: Theme.of(context).canvasColor,
                                    )
                                  : Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.save_outlined, size: 16),
                                        horizontalMargin2XS(),
                                        titleMediumText("Simpan"),
                                      ],
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      );
    },
  );
}
