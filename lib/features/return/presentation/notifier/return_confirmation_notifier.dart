import 'package:viydeb_cashier_pos/features/cashier/data/dto/request/transaction_requests.dart';
import 'package:viydeb_cashier_pos/features/return/data/dto/response/return_confirmation_response.dart';
import 'package:viydeb_cashier_pos/features/return/data/repository/return_repository.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return_line_item.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/notifier/exchange_product_line_notifier.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/notifier/return_line_items_notifier.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/notifier/return_shop_discount_amount.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'return_confirmation_notifier.g.dart';

@riverpod
class ReturnConfirmationNotifier extends _$ReturnConfirmationNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> getReturnConfirmation({
    required String transactionId,
    required Function(ReturnConfirmationResponse) onSuccess,
  }) async {
    final returnRepository = ref.read(returnRepositoryProvider);
    final exchangeLine = ref
        .watch(exchangeProductLineNotifierProvider)
        .map((e) => ProductLineRequest.fromProductLine(e))
        .toList();
    final returnLineItem = ref
        .watch(returnLineItemsNotifierProvider)
        .map((e) => ReturnLineItem.fromRecieptLineItem(e))
        .toList();
    final shopDiscount = ref.watch(returnShopDiscountAmountProvider);
    state = const AsyncLoading();
    var response = await AsyncValue.guard(
      () => returnRepository.getReturnConfirmation(
        transactionId,
        shopDiscount,
        returnLineItem,
        exchangeLine,
      ),
    );
    state = response;
    onSuccess(response.value!);
  }
}
