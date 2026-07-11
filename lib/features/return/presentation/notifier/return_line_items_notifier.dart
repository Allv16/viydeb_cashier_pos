import 'package:viydeb_cashier_pos/features/cashier/domain/reciept_line_items.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'return_line_items_notifier.g.dart';

@riverpod
class ReturnLineItemsNotifier extends _$ReturnLineItemsNotifier {
  @override
  List<RecieptLineItems> build() {
    return [];
  }

  void addRecieptLineItems(RecieptLineItems recieptLineItem) {
    if (state.any((element) => element.id == recieptLineItem.id)) {
      final index = state.indexWhere(
        (element) => element.id == recieptLineItem.id,
      );
      incrementQuantity(index);
      return;
    }
    state = [
      RecieptLineItems(
        id: recieptLineItem.id,
        priceAtPurchase: recieptLineItem.priceAtPurchase,
        productName: recieptLineItem.productDisplayName,
        productSku: recieptLineItem.productSku,
        size: recieptLineItem.size,
        quantity: 1,
        amount: recieptLineItem.quantity
            .toDouble(), // This is a actual quantity of the product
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
    final returnLineItem = state[index];
    if (returnLineItem.amount.toInt() == returnLineItem.quantity) {
      return;
    }
    state = [
      ...state.getRange(0, index),
      returnLineItem.copyWith(quantity: returnLineItem.quantity + 1),
      ...state.getRange(index + 1, state.length),
    ];
  }

  void decrementQuantity(int index) {
    final returnLineItem = state[index];
    if (returnLineItem.quantity == 1) {
      return;
    }
    state = [
      ...state.getRange(0, index),
      returnLineItem.copyWith(quantity: returnLineItem.quantity - 1),
      ...state.getRange(index + 1, state.length),
    ];
  }
}
