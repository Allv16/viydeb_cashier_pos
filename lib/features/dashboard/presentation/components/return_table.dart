import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/shimmers/text_shimmer.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/routing/app_router.dart';
import 'package:viydeb_cashier_pos/core/utils/date_utils.dart';
import 'package:viydeb_cashier_pos/core/utils/number_utils.dart';
import 'package:viydeb_cashier_pos/features/dashboard/data/dto/return_response.dart';
import 'package:viydeb_cashier_pos/features/dashboard/data/repository/dashboard_repository.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/components/payment_method_label.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ReturnTable extends ConsumerWidget {
  const ReturnTable({super.key});
  final int _invoiceFlex = 35;
  final int _dateFlex = 10;
  final int _totalFlex = 10;
  final int _actionsFlex = 4;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<ReturnResponse> returnResponseAsync = ref.watch(
      fetchReturnProvider(page: 1, pageSize: 50),
    );
    return Column(
      children: [
        Container(
          color: Theme.of(context).primaryColorLight.withOpacity(.3),
          padding: const EdgeInsets.symmetric(
            horizontal: PaddingConstants.PADDING_DEFAULT,
            vertical: PaddingConstants.PADDING_XS,
          ),
          child: _layout(
            invoiceCol: labelMediumText("NOTA"),
            dateCol: labelMediumText("WAKTU"),
            totalCol: labelMediumText("TOTAL"),
            actionsCol: SizedBox.shrink(),
          ),
        ),
        ListView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            returnResponseAsync.when(
              data: (response) {
                return Column(
                  children: response.returns
                      .map((e) => _item(context, e))
                      .toList(growable: false),
                );
              },
              loading: () => Padding(
                padding: EdgeInsets.symmetric(vertical: 1),
                child: TextShimmer(width: double.infinity, height: 70),
              ),
              error: (error, stackTrace) => Text(error.toString()),
            ),
          ],
        ),
      ],
    );
  }

  Row _layout({
    required Widget invoiceCol,
    required Widget dateCol,
    required Widget totalCol,
    required Widget actionsCol,
  }) {
    return Row(
      children: [
        Expanded(flex: _invoiceFlex, child: invoiceCol),
        Expanded(flex: _dateFlex, child: dateCol),
        Expanded(
          flex: _totalFlex,
          child: Container(alignment: Alignment.centerRight, child: totalCol),
        ),
        Expanded(
          flex: _actionsFlex,
          child: Container(alignment: Alignment.centerRight, child: actionsCol),
        ),
      ],
    );
  }

  Widget _item(BuildContext context, Return returnObj) {
    return InkWell(
      onTap: () => context.goNamed(
        AppRouteEndpoint.transactionDetail.name,
        extra: returnObj.transactionId,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: PaddingConstants.PADDING_DEFAULT,
          vertical: PaddingConstants.PADDING_SMALL,
        ),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              width: .8,
            ),
          ),
        ),
        child: _layout(
          invoiceCol: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              labelLargeText(
                returnObj.invoiceNumber,
                color: Theme.of(context).primaryColor,
              ),
              PaymentMethodLabel(paymentMethod: returnObj.paymentMethod),
            ],
          ),
          dateCol: labelLargeText(
            parseDateTimeToTimeOnly(returnObj.date),
            color: Theme.of(context).colorScheme.secondary,
          ),
          totalCol: labelLargeText(
            formartToRupiahWithSpaces(returnObj.underpaid),
            color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
          ),
          actionsCol: Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
          ),
        ),
      ),
    );
  }
}
