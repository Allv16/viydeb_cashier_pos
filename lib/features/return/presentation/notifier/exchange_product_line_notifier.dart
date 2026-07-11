import 'package:viydeb_cashier_pos/features/cashier/domain/product.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/product_line.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'exchange_product_line_notifier.g.dart';

@riverpod
class ExchangeProductLineNotifier extends _$ExchangeProductLineNotifier {
  @override
  List<ProductLine> build() {
    return [];
  }

  void addProductLine(Product product) {
    if (state.any(
      (element) => element.product.variant.id == product.variant.id,
    )) {
      final index = state.indexWhere(
        (element) => element.product.variant.id == product.variant.id,
      );
      incrementQuantity(index);
      return;
    }
    state = [
      ProductLine(
        product: product,
        quantity: 1,
        priceAtPurchase: 0,
        subTotal: 0,
      ),
      ...state,
    ];
  }

  void removeProductLine(int index) {
    state = [
      ...state.getRange(0, index),
      ...state.getRange(index + 1, state.length),
    ];
  }

  void incrementQuantity(int index) {
    final productLine = state[index];
    state = [
      ...state.getRange(0, index),
      productLine.copyWith(quantity: productLine.quantity + 1),
      ...state.getRange(index + 1, state.length),
    ];
  }

  void decrementQuantity(int index) {
    final productLine = state[index];
    if (productLine.quantity == 1) {
      return;
    }
    state = [
      ...state.getRange(0, index),
      productLine.copyWith(quantity: productLine.quantity - 1),
      ...state.getRange(index + 1, state.length),
    ];
  }
}
