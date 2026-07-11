import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'return_shop_discount_amount.g.dart';

@riverpod
class ReturnShopDiscountAmount extends _$ReturnShopDiscountAmount {
  @override
  double build() {
    return 0;
  }

  void updateAmount(double amount) {
    state = amount;
  }
}
