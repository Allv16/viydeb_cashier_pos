import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/buttons/filled_button.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/common/widgets/progress_indicator/progress_indicator.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/routing/app_router.dart';
import 'package:viydeb_cashier_pos/core/utils/app_extension.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/component/product_line_list.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/notifier/product_line_notifier.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/notifier/transaction_confirmation_notifier.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/notifier/transaction_shop_discount_amount_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class TransactionPane extends ConsumerStatefulWidget {
  const TransactionPane({super.key});
  @override
  ConsumerState<TransactionPane> createState() => _TransactionPaneState();
}

class _TransactionPaneState extends ConsumerState<TransactionPane> {
  static const _barangFlex = 39;
  static const _ukuranFlex = 5;
  static const _qtyFlex = 23;
  static const _hargaFlex = 21;
  static const _actionButtonFlex = 12;

  @override
  Widget build(BuildContext context) {
    ref.listen(
      transactionConfirmationNotifierProvider,
      (_, state) => state.showSnackbarOnError(context),
    );
    return Expanded(
      child: Column(
        children: [
          _header(),
          verticalMarginXS(),
          const Divider(thickness: 2),
          verticalMarginXS(),
          ProductLineList(),
          verticalMarginXS(),
          const Divider(thickness: 2),
          _footer(
            context,
            ref,
            totalItem: ref.watch(productLinesNotifierProvider).length,
            processTransaction: () async {
              var productLines = ref.watch(productLinesNotifierProvider);
              for (var line in productLines) {
                if (line.isValid == false) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          titleMediumText("Gagal Proses"),
                          verticalMargin2XS(),
                          bodyMediumText(
                            "${line.product.name} tidak memenuhi minimal pembelian",
                          ),
                        ],
                      ),
                      backgroundColor: Theme.of(context).colorScheme.error,
                    ),
                  );
                  return;
                }
              }
              var response = await ref
                  .read(transactionConfirmationNotifierProvider.notifier)
                  .getTransactionConfrimation();

              context.goNamed(
                AppRouteEndpoint.payment.name,
                extra: response.transactionConfirmation,
              );
            },
          ),
        ],
      ),
    );
  }

  Row _header() => transactionLayout(
    barangCol: titleMediumText("Barang"),
    qtyCol: titleMediumText("Qty"),
    hargaCol: titleMediumText("Harga"),
  );

  Row transactionLayout({
    required Widget barangCol,
    required Widget qtyCol,
    required Widget hargaCol,
    Widget? actionBtnCol,
  }) => Row(
    children: [
      Expanded(
        flex: _barangFlex,
        child: Container(child: barangCol),
      ),
      Expanded(
        flex: _qtyFlex,
        child: Container(alignment: Alignment.center, child: qtyCol),
      ),
      Expanded(
        flex: _hargaFlex,
        child: Container(alignment: Alignment.center, child: hargaCol),
      ),
      Expanded(
        flex: _actionButtonFlex,
        child: Container(
          alignment: Alignment.centerRight,
          child: actionBtnCol ?? const SizedBox.shrink(),
        ),
      ),
    ],
  );

  Widget _footer(
    BuildContext context,
    WidgetRef ref, {
    required int totalItem,
    required VoidCallback processTransaction,
  }) => Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          bodyMediumText(
            "Total Item",
            color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
          ),
          bodyMediumText(totalItem.toString()),
        ],
      ),
      verticalMargin2XS(),
      Row(
        children: [
          Expanded(
            child: bodyMediumText(
              "Diskon Toko:",
              color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
            ),
          ),
          InkWell(
            onTap: () async => await _shopDiscountModalBuilder(context, ref),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                bodyMediumText(
                  formartToRupiahWithSpaces(
                    ref.watch(transactionShopDiscountAmountProvider),
                  ),
                ),
                Icon(
                  Icons.edit_outlined,
                  size: 12,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ],
            ),
          ),
        ],
      ),
      verticalMarginDefault(),
      FilledButtonFull(
        text: ref.watch(transactionConfirmationNotifierProvider).isLoading
            ? CustomProgressIndicator(
                size: 16,
                color: Theme.of(context).canvasColor,
              )
            : labelLargeText("Proses"),
        onPressed: processTransaction,
        isActive: totalItem > 0,
      ),
    ],
  );

  Future<void> _shopDiscountModalBuilder(BuildContext context, WidgetRef ref) {
    return showDialog(
      context: context,
      builder: (BuildContext contex) {
        final controller = TextEditingController(
          text: currencyFormatter.formatDouble(
            ref.watch(transactionShopDiscountAmountProvider),
          ),
        );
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
                  child: Text(
                    "Input Diskon Toko",
                    style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(height: PaddingConstants.PADDING_2XL),
                titleSmallText("Nominal Diskon Toko"),
                verticalMarginXS(),
                TextField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  textAlignVertical: TextAlignVertical.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                  inputFormatters: [currencyFormatter],
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                verticalMarginDefault(),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton(
                        onPressed: () {
                          ref
                              .read(
                                transactionShopDiscountAmountProvider.notifier,
                              )
                              .updateAmount(currencyFormatter.getDouble());
                          context.pop();
                        },
                        child: labelLargeText("Set"),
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
}
