import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/common/widgets/progress_indicator/progress_indicator.dart';
import 'package:viydeb_cashier_pos/common/widgets/shimmers/text_shimmer.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/constant/radius_constant.dart';
import 'package:viydeb_cashier_pos/core/routing/app_router.dart';
import 'package:viydeb_cashier_pos/core/utils/app_extension.dart';
import 'package:viydeb_cashier_pos/core/utils/date_utils.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/core/utils/states/empty_state.dart';
import 'package:viydeb_cashier_pos/features/dashboard/data/repository/dashboard_repository.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/last_transaction_table.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/overview_item.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/overview_item_shimmer.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/payment_method_label.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/return_table.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/transaction_table.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/notifier/search_transaction_by_invoice_notifier.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/notifier/printer_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class Overviewlist2 extends ConsumerStatefulWidget {
  const Overviewlist2({super.key});

  @override
  ConsumerState<Overviewlist2> createState() => _Overviewlist2State();
}

class _Overviewlist2State extends ConsumerState<Overviewlist2> {
  late TextEditingController invoiceController;
  final _formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    invoiceController = TextEditingController();
  }

  Future<void> onSearchInvoiceNumber() async {
    if (_formKey.currentState!.validate()) {
      // unfocus the textfield
      FocusScope.of(context).unfocus();
      await ref
          .read(searchTransactionByInvoiceNotifierProvider.notifier)
          .searchTransactionByInvoice(
            invoice: invoiceController.text,
            onSuccess: (transactionId) => {
              context.pushNamed(
                AppRouteEndpoint.transactionDetail.name,
                extra: transactionId,
              ),
              invoiceController.clear(),
            },
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final fetchDashboardSummaryAsync = ref.watch(fetchDashboardSummaryProvider);
    final fetchLastTransactionAsync = ref.watch(fetchLastTransactionProvider);
    final searchTransactionState = ref.watch(
      searchTransactionByInvoiceNotifierProvider,
    );
    ref.listen(
      searchTransactionByInvoiceNotifierProvider,
      (_, state) => state.showSnackbarOnError(context),
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Transaction List Card
        Expanded(
          child: Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    left: PaddingConstants.PADDING_DEFAULT,
                    right: PaddingConstants.PADDING_DEFAULT,
                    top: PaddingConstants.PADDING_DEFAULT,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      titleMediumText("Daftar Transaksi"),
                      verticalMarginDefault(),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Form(
                              key: _formKey,
                              child: TextFormField(
                                controller: invoiceController,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: Theme.of(
                                    context,
                                  ).colorScheme.surfaceContainerHigh,
                                  hintText: "cari berdasarkan nomor nota",
                                  hintStyle: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onSurface.withOpacity(.6),
                                      ),
                                  prefixIcon: Icon(Icons.search),
                                  suffixIcon: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        invoiceController =
                                            TextEditingController();
                                      });
                                      _formKey.currentState!.reset();
                                    },
                                    icon: Icon(
                                      Icons.clear_rounded,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurface.withOpacity(.6),
                                    ),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      RadiusConstants.RADIUS_SMALL,
                                    ),
                                    borderSide: BorderSide.none,
                                  ),
                                  contentPadding: EdgeInsets.symmetric(
                                    vertical: PaddingConstants.PADDING_SMALL,
                                  ),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Nomor nota tidak boleh kosong';
                                  } else if (value.length != 14) {
                                    return 'Format nomor nota salah';
                                  }
                                  return null;
                                },
                                onFieldSubmitted: (_) =>
                                    onSearchInvoiceNumber(),
                              ),
                            ),
                          ),
                          horizontalMarginDefault(),
                          FilledButton(
                            onPressed: searchTransactionState.isLoading
                                ? null
                                : () => onSearchInvoiceNumber(),
                            child: searchTransactionState.isLoading
                                ? CustomProgressIndicator()
                                : Text("Cari"),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                verticalMarginDefault(),
                TransactionTable(),
              ],
            ),
          ),
        ),
        //Last Net Sales And Last Transaction Card
        Expanded(
          child: Column(
            children: [
              //Net Sales Overview Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(
                    PaddingConstants.PADDING_DEFAULT,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      titleMediumText("Kas Bersih"),
                      bodySmallText(
                        "Jumlah kas bersih yang tersedia saat ini",
                        color: Theme.of(
                          context,
                        ).colorScheme.secondary.withOpacity(.8),
                      ),
                      verticalMarginDefault(),
                      fetchDashboardSummaryAsync.when(
                        data: (response) => Row(
                          children: [
                            OverviewItem(
                              icon: Icon(
                                Icons.account_balance_wallet_outlined,
                                color: Theme.of(context).primaryColor,
                                size: 28,
                              ),
                              iconBackgorundColor: Theme.of(
                                context,
                              ).colorScheme.primaryContainer,
                              subtitle: "Kas Bersih",
                              title: formartToRupiahWithSpaces(
                                response.data.netIncomeByCash,
                              ),
                            ),
                          ],
                        ),
                        loading: () => OverviewItemShimmer(
                          subtitleWidth: 50,
                          titleWidth: 100,
                        ),
                        error: (error, stackTrace) => Text(
                          "Error: $error",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              verticalMargin2XS(),
              //Last Transaction Card
              fetchLastTransactionAsync.when(
                data: (response) => response.data != null
                    ? Card(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                left: PaddingConstants.PADDING_DEFAULT,
                                right: PaddingConstants.PADDING_DEFAULT,
                                top: PaddingConstants.PADDING_DEFAULT,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          titleMediumText("Transaksi Terakhir"),
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.access_time_outlined,
                                                color: Theme.of(context)
                                                    .colorScheme
                                                    .secondary
                                                    .withOpacity(.8),
                                                size: 12,
                                              ),
                                              horizontalMargin2XS(),
                                              bodySmallText(
                                                timeAgo(
                                                  response
                                                      .data!
                                                      .transactionDate,
                                                ),
                                                color: Theme.of(context)
                                                    .colorScheme
                                                    .secondary
                                                    .withOpacity(.8),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      OutlinedButton.icon(
                                        style: OutlinedButton.styleFrom(
                                          side: BorderSide(
                                            color: Theme.of(
                                              context,
                                            ).primaryColor,
                                          ),
                                        ),
                                        label: bodySmallText("Print"),
                                        onPressed: () => ref
                                            .read(
                                              printerNotifierProvider.notifier,
                                            )
                                            .printReceipt(response.data!),
                                        icon: Icon(
                                          Icons.print_outlined,
                                          size: 20,
                                        ),
                                      ),
                                    ],
                                  ),
                                  verticalMarginDefault(),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      InkWell(
                                        onTap: () => context.goNamed(
                                          AppRouteEndpoint
                                              .transactionDetail
                                              .name,
                                          extra: response.data!.transactionId,
                                        ),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            titleMediumText(
                                              response.data!.invoiceNumber,
                                              color: Theme.of(
                                                context,
                                              ).primaryColor,
                                            ),
                                            Icon(
                                              Icons.arrow_outward_outlined,
                                              color: Theme.of(
                                                context,
                                              ).primaryColor.withOpacity(.8),
                                              size: 10,
                                            ),
                                          ],
                                        ),
                                      ),
                                      PaymentMethodLabel(
                                        paymentMethod:
                                            response.data!.paymentMethod,
                                      ),
                                    ],
                                  ),
                                  verticalMarginXS(),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      OverviewItem(
                                        icon: Icon(
                                          Icons.call_received_outlined,
                                          color: Theme.of(context).primaryColor,
                                          size: 14,
                                        ),
                                        iconBackgorundColor: Theme.of(
                                          context,
                                        ).colorScheme.primaryContainer,
                                        subtitle: "Total Belanja",
                                        title: formartToRupiahWithSpaces(
                                          response.data!.totalAmount,
                                        ),
                                        iconSize: 24,
                                      ),
                                      SizedBox(width: 32),
                                      OverviewItem(
                                        icon: Icon(
                                          Icons.local_mall_outlined,
                                          color: AppColors.success,
                                          size: 14,
                                        ),
                                        iconBackgorundColor: AppColors.success
                                            .withOpacity(.1),
                                        subtitle: "Item",
                                        title: response.data!.lineItems.length
                                            .toString(),
                                        iconSize: 24,
                                      ),
                                      SizedBox(width: 32),
                                      OverviewItem(
                                        icon: Icon(
                                          Icons.local_atm_outlined,
                                          color: AppColors.errorSurface,
                                          size: 14,
                                        ),
                                        iconBackgorundColor: AppColors.error
                                            .withOpacity(.4),
                                        subtitle: "Kembalian",
                                        title: formartToRupiahWithSpaces(
                                          response.data!.change,
                                        ),
                                        iconSize: 24,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            verticalMarginDefault(),
                            LastTransactionTable(
                              lineItems: response.data!.lineItems,
                            ),
                          ],
                        ),
                      )
                    : _lastTransactionEmptyState(),
                loading: () => _lastTransactionLoadingState(),
                error: (error, stackTrace) => Text(
                  "Error: $error",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),

              //Return List Card
              fetchDashboardSummaryAsync.when(
                data: (summary) {
                  if (summary.data.returnSummary.returnCount == 0) {
                    return _returListEmptyState();
                  }
                  return Card(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: PaddingConstants.PADDING_DEFAULT,
                            vertical: PaddingConstants.PADDING_DEFAULT,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              titleMediumText("Daftar Retur"),
                              verticalMarginDefault(),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  OverviewItem(
                                    icon: Icon(
                                      Icons.local_mall_outlined,
                                      size: 14,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                    iconSize: 24,
                                    iconBackgorundColor: Theme.of(
                                      context,
                                    ).colorScheme.primaryContainer,
                                    title: formartToRupiahWithSpaces(
                                      summary.data.returnSummary.totalUnderpaid,
                                    ),
                                    subtitle: "Total Kekurangan",
                                  ),
                                  OverviewItem(
                                    icon: Icon(
                                      Icons.money_off_csred_outlined,
                                      size: 14,
                                      color: AppColors.errorSurface,
                                    ),
                                    iconSize: 24,
                                    iconBackgorundColor: AppColors.error,
                                    title: formartToRupiahWithSpaces(
                                      summary.data.returnSummary.totalDiscount,
                                    ),
                                    subtitle: "Total Diskon",
                                  ),
                                  OverviewItem(
                                    icon: Icon(
                                      Icons.compare_arrows_outlined,
                                      size: 14,
                                      color: AppColors.success,
                                    ),
                                    iconSize: 24,
                                    iconBackgorundColor: AppColors.success
                                        .withOpacity(.1),
                                    title: summary
                                        .data
                                        .returnSummary
                                        .returnCount
                                        .toString(),
                                    subtitle: "Retur",
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        ReturnTable(),
                      ],
                    ),
                  );
                },
                error: (error, stackTrace) => Text(
                  "Error: $error",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                loading: () => _returnLoadingState(context),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Card _lastTransactionLoadingState() {
    return Card(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: PaddingConstants.PADDING_DEFAULT,
              right: PaddingConstants.PADDING_DEFAULT,
              top: PaddingConstants.PADDING_DEFAULT,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                titleMediumText("Transaksi Terakhir"),
                TextShimmer(width: 120, height: 12),
                verticalMarginDefault(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextShimmer(width: 150, height: 20),
                    TextShimmer(width: 50, height: 20),
                  ],
                ),
                verticalMarginXS(),
                Row(
                  children: [
                    OverviewItemShimmer(
                      titleWidth: 110,
                      subtitleWidth: 60,
                      iconSize: 24,
                    ),
                    Expanded(child: Container()),
                    OverviewItemShimmer(
                      titleWidth: 32,
                      subtitleWidth: 54,
                      iconSize: 24,
                    ),
                    Expanded(child: Container()),
                    OverviewItemShimmer(
                      titleWidth: 76,
                      subtitleWidth: 60,
                      iconSize: 24,
                    ),
                  ],
                ),
              ],
            ),
          ),
          verticalMarginDefault(),
          TextShimmer(width: double.infinity, height: 24),
          SizedBox(height: 2),
          TextShimmer(width: double.infinity, height: 24),
          SizedBox(height: 2),
          TextShimmer(width: double.infinity, height: 24),
          SizedBox(height: 2),
          TextShimmer(width: double.infinity, height: 24),
        ],
      ),
    );
  }

  Card _lastTransactionEmptyState() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.only(
          left: PaddingConstants.PADDING_DEFAULT,
          right: PaddingConstants.PADDING_DEFAULT,
          top: PaddingConstants.PADDING_DEFAULT,
          bottom: PaddingConstants.PADDING_DEFAULT,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            titleMediumText("Transaksi Terakhir"),
            verticalMarginDefault(),
            EmptyState(
              title: "Transaksi Tidak Ditemukan",
              subtitle: "Belum ada transaksi terbaru",
              scaleToScreen: .15,
            ),
          ],
        ),
      ),
    );
  }

  Card _returnLoadingState(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: PaddingConstants.PADDING_DEFAULT,
              vertical: PaddingConstants.PADDING_DEFAULT,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                titleMediumText("Daftar Retur"),
                verticalMarginDefault(),
                Row(
                  children: [
                    OverviewItemShimmer(titleWidth: 90, subtitleWidth: 100),
                    SizedBox(width: 64),
                    OverviewItemShimmer(titleWidth: 30, subtitleWidth: 50),
                  ],
                ),
              ],
            ),
          ),
          Column(
            children: [
              Container(
                color: Theme.of(context).primaryColorLight.withOpacity(.3),
                padding: const EdgeInsets.symmetric(
                  horizontal: PaddingConstants.PADDING_DEFAULT,
                  vertical: PaddingConstants.PADDING_XS,
                ),
                child: Row(
                  children: [
                    labelMediumText("NOTA"),
                    Expanded(flex: 30, child: SizedBox()),
                    labelMediumText("WAKTU"),
                    Expanded(flex: 10, child: SizedBox()),
                    labelMediumText("TOTAL"),
                    Expanded(flex: 5, child: SizedBox()),
                  ],
                ),
              ),
              verticalMargin2XS(),
              TextShimmer(height: 50, width: double.infinity),
            ],
          ),
        ],
      ),
    );
  }

  Card _returListEmptyState() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: PaddingConstants.PADDING_DEFAULT,
          vertical: PaddingConstants.PADDING_DEFAULT,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            titleMediumText("Daftar Retur"),
            verticalMarginDefault(),
            EmptyState(
              title: "Retur Tidak Ditemukan",
              subtitle: "Belum ada retur yang dilakukan",
              scaleToScreen: .1,
            ),
          ],
        ),
      ),
    );
  }
}
