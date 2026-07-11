import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/common/widgets/progress_indicator/progress_indicator.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/routing/app_router.dart';
import 'package:viydeb_cashier_pos/core/utils/app_extension.dart';
import 'package:viydeb_cashier_pos/core/utils/date_utils.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/notifier/get_product_by_barcode_notifier.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/components/exchange_product_card.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/components/invoice_product_line_card.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/components/product_list_card.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/components/return_line_item_card.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/notifier/exchange_product_line_notifier.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/notifier/return_confirmation_notifier.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/notifier/return_shop_discount_amount.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/notifier/total_exchange_line_items_notifier.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/notifier/total_return_line_items_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ReturnPage extends ConsumerStatefulWidget {
  final Reciept reciept;
  const ReturnPage(this.reciept, {super.key});

  @override
  ConsumerState<ReturnPage> createState() => _ReturnPageState();
}

class _ReturnPageState extends ConsumerState<ReturnPage> {
  final _barcodeBuffer = StringBuffer();
  final _focusNode = FocusNode();
  late Reciept reciept;

  @override
  void initState() {
    super.initState();
    reciept = widget.reciept;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    final returnConfirmationState = ref.watch(
      returnConfirmationNotifierProvider,
    );
    final getProductBarcodeState = ref.watch(
      getProductByBarcodeNotifierProvider,
    );

    ref.listen(
      returnConfirmationNotifierProvider,
      (_, state) => state.showSnackbarOnError(context),
    );

    bool validate() {
      final totalReturnLineItems = ref.watch(
        totalReturnLineItemsNotifierProvider,
      );
      final totalExchangeLineItems = ref.watch(
        totalExchangeLineItemsNotifierProvider,
      );

      if (totalReturnLineItems > 0) {
        return totalExchangeLineItems -
                totalReturnLineItems -
                ref.watch(returnShopDiscountAmountProvider) >=
            0;
      }
      return false;
    }

    Future<void> onSubmit() async {
      if (getDaysBetween(reciept.transactionDate, DateTime.now()) > 3) {
        var isAllowed = await _confirmationModal(context);
        if (isAllowed == false) return;
      }
      ref
          .read(returnConfirmationNotifierProvider.notifier)
          .getReturnConfirmation(
            transactionId: reciept.transactionId,
            onSuccess: (returnConfirmationResponse) {
              context.pushNamed(
                AppRouteEndpoint.returnItemPayment.name,
                extra: returnConfirmationResponse.returnConfirmation,
                queryParameters: {
                  'invoiceNumber': reciept.invoiceNumber,
                  'transactionId': reciept.transactionId,
                },
              );
            },
          );
    }

    return KeyboardListener(
      autofocus: true,
      focusNode: _focusNode,
      onKeyEvent: (value) async {
        if (value is KeyDownEvent) {
          final key = value.logicalKey.keyLabel;
          if (key == 'Enter' || key == 'Return') {
            final barcode = _barcodeBuffer.toString();
            _barcodeBuffer.clear();
            var product = await ref
                .read(getProductByBarcodeNotifierProvider.notifier)
                .get(barcode);
            ref
                .read(exchangeProductLineNotifierProvider.notifier)
                .addProductLine(product);
            ref
                .read(totalExchangeLineItemsNotifierProvider.notifier)
                .updateTotalValueExchangeLineItems();
          } else if (key.length == 1) {
            _barcodeBuffer.write(key);
          }
        }
      },
      child: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: PaddingConstants.PADDING_DEFAULT,
          vertical: PaddingConstants.PADDING_SMALL,
        ),
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          AppBar(
            leading: IconButton(
              onPressed: () {
                context.goNamed(
                  AppRouteEndpoint.transactionDetail.name,
                  extra: reciept.transactionId,
                );
              },
              icon: Icon(
                Icons.arrow_back,
                color: Theme.of(context).primaryColor,
              ),
            ),
          ),
          titleLargeText("Retur Barang", color: Theme.of(context).primaryColor),
          Row(
            children: [
              labelLargeText("Nota #${reciept.invoiceNumber}"),
              horizontalMarginSmall(),
              Row(
                children: [
                  Icon(
                    Icons.access_time_outlined,
                    size: 12,
                    color:
                        getDaysBetween(
                              reciept.transactionDate,
                              DateTime.now(),
                            ) >
                            3
                        ? Theme.of(context).colorScheme.error
                        : Theme.of(
                            context,
                          ).colorScheme.secondary.withOpacity(.8),
                  ),
                  SizedBox(width: 2),
                  bodySmallText(
                    timeAgo(reciept.transactionDate),
                    color:
                        getDaysBetween(
                              reciept.transactionDate,
                              DateTime.now(),
                            ) >
                            3
                        ? Theme.of(context).colorScheme.error
                        : Theme.of(
                            context,
                          ).colorScheme.secondary.withOpacity(.8),
                  ),
                ],
              ),
            ],
          ),
          verticalMarginDefault(),
          titleMediumText("Pengembalian Barang"),
          bodySmallText(
            "Pilih barang yang akan dikembalikan",
            color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
          ),
          SizedBox(
            height: MediaQuery.of(context).size.height * .5,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: InvoiceProductLineCard(
                    recieptLineItems: reciept.lineItems,
                  ),
                ),
                Expanded(child: ReturnLineItemCard()),
              ],
            ),
          ),
          verticalMarginDefault(),
          Divider(
            color: Theme.of(context).colorScheme.primary.withOpacity(.2),
            thickness: 8,
          ),
          verticalMarginDefault(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  titleMediumText("Tukar Barang"),
                  bodySmallText(
                    "Pilih barang yang akan ditukar",
                    color: Theme.of(
                      context,
                    ).colorScheme.secondary.withOpacity(.8),
                  ),
                ],
              ),
              OutlinedButton.icon(
                onPressed: () => _focusNode.requestFocus(),
                label: labelMediumText("Barcode Scanner"),
                icon: getProductBarcodeState.isLoading
                    ? CustomProgressIndicator(size: 16)
                    : Icon(Icons.barcode_reader, size: 16),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Theme.of(context).primaryColor),
                ),
              ),
            ],
          ),
          SizedBox(
            height: MediaQuery.of(context).size.height * .7,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ProductListCard(
                    pageSize: 5,
                    onProductTap: (product) {
                      ref
                          .read(exchangeProductLineNotifierProvider.notifier)
                          .addProductLine(product);
                      ref
                          .read(totalExchangeLineItemsNotifierProvider.notifier)
                          .updateTotalValueExchangeLineItems();
                    },
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      Expanded(child: ExchangeProductCard()),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed:
                              returnConfirmationState.isLoading || !validate()
                              ? null
                              : () => onSubmit(),
                          child: returnConfirmationState.isLoading
                              ? CustomProgressIndicator()
                              : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.check, size: 20),
                                    horizontalMargin2XS(),
                                    labelLargeText("Proses"),
                                  ],
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<bool?> _confirmationModal(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              Icon(
                Icons.warning_amber_rounded,
                color: AppColors.warning,
                size: 30,
              ),
              horizontalMarginXS(),
              titleLargeText("Peringatan Batas Hari Retur!"),
            ],
          ),
          content: bodyMediumText(
            "Nota ini sudah melewati batas hari retur, pastikan sudah mendapatkan persetujuan dari pemilik toko sebelum melanjutkan.",
            color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
          ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: labelLargeText("Batal"),
            ),
            OutlinedButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Theme.of(context).primaryColor),
              ),
              child: labelLargeText("Tetap Lanjutkan"),
            ),
          ],
        );
      },
    );
  }
}
