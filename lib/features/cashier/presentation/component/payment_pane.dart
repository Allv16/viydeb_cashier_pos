import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/buttons/icon_button.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/common/widgets/progress_indicator/progress_indicator.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/routing/app_router.dart';
import 'package:viydeb_cashier_pos/core/utils/app_extension.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/transaction_confirmation.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/component/payment_modal.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/notifier/product_line_notifier.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/notifier/transaction_create_notifier.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/notifier/transaction_member_notifier.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/notifier/transaction_shop_discount_amount_notifier.dart';
import 'package:viydeb_cashier_pos/features/dashboard/data/repository/dashboard_repository.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/notifier/printer_notifier.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class PaymentPane extends ConsumerStatefulWidget {
  final TransactionConfirmation transactionConfirmation;
  const PaymentPane({super.key, required this.transactionConfirmation});

  @override
  PaymentPaneState createState() => PaymentPaneState();
}

class PaymentPaneState extends ConsumerState<PaymentPane> {
  final List<double> _nominal = [
    10000,
    20000,
    50000,
    100000,
    150000,
    200000,
    300000,
    400000,
    500000,
    600000,
  ];
  final _controller = TextEditingController(
    text: currencyFormatter.formatDouble(0),
  );
  bool _submitted = false;
  PaymentMethod _paymentMethod = PaymentMethod.Cash;
  String? get _errorText {
    if (_controller.text.isEmpty) {
      return "Nominal tidak boleh kosong";
    }
    // if nominal is lesser than total amount
    if (currencyFormatter.getDouble() <
        widget.transactionConfirmation.totalAmount) {
      return "Nominal pembayaran kurang dari total transaksi";
    }

    return null;
  }

  void _payTransaction() async {
    setState(() {
      _submitted = true;
    });

    double nominal = 0.0;
    switch (_paymentMethod) {
      case PaymentMethod.Cash:
        if (_errorText != null) {
          return;
        }
        nominal = currencyFormatter.getDouble();
        break;
      case PaymentMethod.BankTransfer:
        break;
      case PaymentMethod.Qris:
        break;
    }
    var recieptResponse = await ref
        .read(transactionCreateNotifierProvider.notifier)
        .createTransaction(amountPaid: nominal, paymentMethod: _paymentMethod);
    ref
        .read(printerNotifierProvider.notifier)
        .printReceipt(recieptResponse.reciept);
    await paymentModalBuilder(context, ref, recieptResponse.reciept);
    ref.invalidate(productLinesNotifierProvider);
    ref.invalidate(transactionShopDiscountAmountProvider);
    ref.invalidate(fetchDashboardSummaryProvider);
    ref.invalidate(fetchTransactionProvider);
    ref.invalidate(fetchLastTransactionProvider);
    ref.invalidate(transactionMemberNotifierProvider);
    context.goNamed(AppRouteEndpoint.cashier.name);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(
      transactionCreateNotifierProvider,
      (_, state) => state.showSnackbarOnError(context),
    );
    final createTransactionState = ref.watch(transactionCreateNotifierProvider);
    final screen = MediaQuery.of(context).size;
    return ValueListenableBuilder(
      valueListenable: _controller,
      builder: (context, TextEditingValue value, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            titleLargeText("Pembayaran", color: Theme.of(context).primaryColor),
            bodyMediumText(
              "pilih metode pembayaran yang sesuai",
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.4),
            ),
            Divider(thickness: 1.2),
            verticalMarginDefault(),
            titleMediumText("Metode Pembayaran"),
            verticalMarginXS(),
            Row(
              children: [
                _paymentMethod == PaymentMethod.Cash
                    ? iconButtonWithSubtitle(
                        icon: Icon(
                          Icons.payments_outlined,
                          size: 28,
                          color: Theme.of(context).canvasColor,
                        ),
                        subtitle: titleSmallText(
                          "Cash",
                          color: Theme.of(context).canvasColor,
                        ),
                        color: Theme.of(context).primaryColor,
                        onPressed: () {},
                      )
                    : iconButtonOutlinedWithSubtitle(
                        icon: Icon(
                          Icons.payments_outlined,
                          size: 28,
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        subtitle: titleSmallText(
                          "Cash",
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        onPressed: () {
                          setState(() {
                            _paymentMethod = PaymentMethod.Cash;
                          });
                        },
                      ),
                horizontalMarginDefault(),
                _paymentMethod == PaymentMethod.BankTransfer
                    ? iconButtonWithSubtitle(
                        icon: Icon(
                          Icons.payments_outlined,
                          size: 28,
                          color: Theme.of(context).canvasColor,
                        ),
                        subtitle: titleSmallText(
                          "Transfer",
                          color: Theme.of(context).canvasColor,
                        ),
                        color: Theme.of(context).primaryColor,
                        onPressed: () {},
                      )
                    : iconButtonOutlinedWithSubtitle(
                        icon: Icon(
                          Icons.payments_outlined,
                          size: 28,
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        subtitle: titleSmallText(
                          "Transfer",
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        onPressed: () {
                          setState(() {
                            _controller.text = currencyFormatter.formatDouble(
                              0,
                            );
                            _paymentMethod = PaymentMethod.BankTransfer;
                          });
                        },
                      ),
                horizontalMarginDefault(),
                _paymentMethod == PaymentMethod.Qris
                    ? iconButtonWithSubtitle(
                        icon: Icon(
                          Icons.payments_outlined,
                          size: 28,
                          color: Theme.of(context).canvasColor,
                        ),
                        subtitle: titleSmallText(
                          "QRIS",
                          color: Theme.of(context).canvasColor,
                        ),
                        color: Theme.of(context).primaryColor,
                        onPressed: () {},
                      )
                    : iconButtonOutlinedWithSubtitle(
                        icon: Icon(
                          Icons.payments_outlined,
                          size: 28,
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        subtitle: titleSmallText(
                          "QRIS",
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        onPressed: () {
                          setState(() {
                            _controller.text = currencyFormatter.formatDouble(
                              0,
                            );
                            _paymentMethod = PaymentMethod.Qris;
                          });
                        },
                      ),
              ],
            ),
            _paymentMethod == PaymentMethod.Cash
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      verticalMarginDefault(),
                      titleSmallText("Nominal Pembayaran"),
                      verticalMarginXS(),
                      TextField(
                        controller: _controller,
                        keyboardType: TextInputType.number,
                        textAlignVertical: TextAlignVertical.center,
                        style: Theme.of(context).textTheme.headlineMedium,
                        inputFormatters: [currencyFormatter],
                        decoration: InputDecoration(
                          helper: labelMediumText(
                            "*pastikan jumlah uang yang diterima sesuai dengan yang di layar.",
                            color: Theme.of(
                              context,
                            ).colorScheme.secondary.withOpacity(0.4),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          errorText: _submitted ? _errorText : null,
                          suffix: IconButton(
                            onPressed: () {
                              setState(() {
                                _controller
                                    .text = currencyFormatter.formatDouble(
                                  widget.transactionConfirmation.totalAmount,
                                );
                              });
                            },
                            icon: Icon(
                              Icons.subdirectory_arrow_left_outlined,
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                        ),
                      ),
                      verticalMarginDefault(),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      verticalMarginDefault(),
                      Row(
                        children: [
                          Icon(
                            Icons.warning,
                            color: AppColors.warning,
                            size: 20,
                          ),
                          horizontalMargin2XS(),
                          titleMediumText(
                            "Peringatan",
                            color: AppColors.warning,
                          ),
                        ],
                      ),
                      verticalMargin2XS(),
                      bodySmallText(
                        "Tunggu pembayaran dan pastikan pembayaran telah diterima sebelum menekan tombol 'Bayar'.",
                      ),
                    ],
                  ),
            Expanded(
              child: _paymentMethod == PaymentMethod.Cash
                  ? Wrap(
                      spacing: PaddingConstants.PADDING_XS,
                      runSpacing: PaddingConstants.PADDING_XS,
                      children: _nominal
                          .map(
                            (e) => FilledButton(
                              onPressed:
                                  widget.transactionConfirmation.totalAmount > e
                                  ? null
                                  : () {
                                      _controller.text = currencyFormatter
                                          .formatDouble(e);
                                    },
                              style: FilledButton.styleFrom(
                                backgroundColor: Theme.of(
                                  context,
                                ).colorScheme.primary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                minimumSize: Size(screen.width / 9, 40),
                              ),
                              child: titleSmallText(
                                formartToRupiah(e),
                                color: Colors.white,
                              ),
                            ),
                          )
                          .toList(),
                    )
                  : SizedBox(),
            ),
            verticalMarginDefault(),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      context.pop();
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.arrow_back,
                          size: 16,
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        labelLargeText(
                          "Batal",
                          color: Theme.of(context).colorScheme.outline,
                        ),
                      ],
                    ),
                  ),
                ),
                horizontalMarginDefault(),
                Expanded(
                  child: FilledButton(
                    onPressed: createTransactionState.isLoading
                        ? null
                        : _payTransaction,
                    child: createTransactionState.isLoading
                        ? CustomProgressIndicator()
                        : labelLargeText("Bayar"),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
