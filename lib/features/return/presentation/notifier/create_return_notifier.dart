import 'package:viydeb_cashier_pos/features/cashier/data/dto/request/transaction_requests.dart';
import 'package:viydeb_cashier_pos/features/return/data/dto/response/create_return_response.dart';
import 'package:viydeb_cashier_pos/features/return/data/repository/return_repository.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return_line_item.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/notifier/exchange_product_line_notifier.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/notifier/return_line_items_notifier.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/notifier/return_shop_discount_amount.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'create_return_notifier.g.dart';

@riverpod
class CreateReturnNotifier extends _$CreateReturnNotifier {
  @override
  FutureOr<void> build() {}

  Future<CreateReturnResponse> createReturn(
    String transactionId,
    double amountPaid,
    PaymentMethod paymentMethod,
  ) async {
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
    var data = await AsyncValue.guard(
      () => returnRepository.createReturn(
        transactionId,
        amountPaid,
        shopDiscount,
        returnLineItem,
        exchangeLine,
        paymentMethod,
      ),
    );
    state = data;
    return data.value!;
  }
}
