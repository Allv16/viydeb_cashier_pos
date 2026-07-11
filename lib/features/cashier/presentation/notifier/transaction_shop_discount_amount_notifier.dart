import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'transaction_shop_discount_amount_notifier.g.dart';

@riverpod
class TransactionShopDiscountAmount extends _$TransactionShopDiscountAmount {
  @override
  double build() {
    return 0;
  }

  void updateAmount(double amount) {
    state = amount;
  }
}
