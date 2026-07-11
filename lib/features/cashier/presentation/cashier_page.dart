import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/common/widgets/progress_indicator/progress_indicator.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/utils/app_extension.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/component/find_member_modal.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/component/transaction_pane.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/notifier/get_product_by_barcode_notifier.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/notifier/product_line_notifier.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/notifier/transaction_member_notifier.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/notifier/printer_notifier.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/components/product_list_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CashierPage extends ConsumerStatefulWidget {
  const CashierPage({super.key});

  @override
  ConsumerState<CashierPage> createState() => _CashierPageState();
}

class _CashierPageState extends ConsumerState<CashierPage> {
  final _barcodeBuffer = StringBuffer();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(printerNotifierProvider.notifier).initPrinter();
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    super.dispose();
    _focusNode.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final getProductBarcodeState = ref.watch(
      getProductByBarcodeNotifierProvider,
    );
    final member = ref.watch(transactionMemberNotifierProvider);

    ref.listen(
      getProductByBarcodeNotifierProvider,
      (_, state) => state.showSnackbarOnError(context),
    );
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
                .read(productLinesNotifierProvider.notifier)
                .addProductLine(product);
          } else if (key.length == 1) {
            _barcodeBuffer.write(key);
          }
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: PaddingConstants.PADDING_2XS,
          vertical: PaddingConstants.PADDING_DEFAULT,
        ),
        child: Row(
          children: [
            Expanded(
              flex: 55, // 50% of the screen
              child: ProductListCard(
                onProductTap: (product) => ref
                    .read(productLinesNotifierProvider.notifier)
                    .addProductLine(product),
              ),
            ),
            horizontalMarginDefault(),
            Expanded(
              flex: 45,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: PaddingConstants.PADDING_DEFAULT,
                ),
                color: Colors.transparent,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        titleLargeText(
                          "Transaksi",
                          color: Theme.of(context).primaryColor,
                        ),
                        OutlinedButton.icon(
                          onPressed: () => _focusNode.requestFocus(),
                          icon: getProductBarcodeState.isLoading
                              ? CustomProgressIndicator(size: 16)
                              : Icon(Icons.barcode_reader, size: 16),
                          label: labelMediumText("Barcode Scanner"),
                        ),
                      ],
                    ),
                    verticalMarginDefault(),
                    // w full but h fixed then add border
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: PaddingConstants.PADDING_DEFAULT,
                        vertical: PaddingConstants.PADDING_SMALL,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Theme.of(
                            context,
                          ).colorScheme.onSurface.withOpacity(.4),
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Icon(
                                    Icons.person,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                  horizontalMarginSmall(),
                                  titleMediumText(
                                    member != null ? member.name : "Non Member",
                                  ),
                                ],
                              ),
                              labelMediumText(
                                member != null
                                    ? "${member.address} | ${member.phone}"
                                    : "- - -",
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurfaceVariant,
                              ),
                            ],
                          ),
                          const Spacer(),
                          Material(
                            color: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(40),
                            ),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(40),
                              onTap: () async {
                                if (member == null) {
                                  final foundMember =
                                      await findMemberModalBuilder(
                                        context,
                                        ref,
                                      );
                                  if (foundMember != null) {
                                    ref
                                        .read(
                                          transactionMemberNotifierProvider
                                              .notifier,
                                        )
                                        .setMember(foundMember);
                                  }
                                } else {
                                  ref
                                      .read(
                                        transactionMemberNotifierProvider
                                            .notifier,
                                      )
                                      .clearMember();
                                }
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(40),
                                  color: member != null
                                      ? Theme.of(context)
                                            .colorScheme
                                            .onPrimaryContainer
                                            .withOpacity(.1)
                                      : Theme.of(
                                          context,
                                        ).primaryColor.withOpacity(0.1),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(
                                    PaddingConstants.PADDING_SMALL,
                                  ),
                                  child: Icon(
                                    member != null
                                        ? Icons.cancel
                                        : Icons.search,
                                    color: member != null
                                        ? Theme.of(context)
                                              .colorScheme
                                              .onPrimaryContainer
                                              .withOpacity(.8)
                                        : Theme.of(context).primaryColor,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    verticalMarginDefault(),
                    const TransactionPane(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
