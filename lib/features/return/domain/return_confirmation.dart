import 'package:viydeb_cashier_pos/features/return/domain/exchange_item_confirmation.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return_line_item_confirmation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'return_confirmation.freezed.dart';
part 'return_confirmation.g.dart';

@freezed
abstract class ReturnConfirmation with _$ReturnConfirmation {
  @JsonSerializable(explicitToJson: true)
  const ReturnConfirmation._();
  const factory ReturnConfirmation({
    @JsonKey(name: "return_line_items")
    required List<ReturnLineItemConfirmation> returnLineItems,
    @JsonKey(name: "exchange_items")
    required List<ExchangeItemConfirmation> exchangeItems,
    @JsonKey(name: "total_return_value") required double totalReturnedValue,
    @JsonKey(name: "total_exchange_value") required double totalExchangeValue,
    @JsonKey(name: "discount") required double shopDiscount,
    @JsonKey(name: "deficit") required double deficit,
    @JsonKey(name: "underpaid") required double underpaid,
    @JsonKey(name: "rounding") required double rounding,
  }) = _ReturnConfirmation;

  int sumOfReturnedQuantity() {
    return returnLineItems.fold(
      0,
      (previousValue, element) => previousValue + element.returnedQuantity,
    );
  }

  int sumOfExchangeQuantity() {
    return exchangeItems.fold(
      0,
      (previousValue, element) => previousValue + element.quantity,
    );
  }

  factory ReturnConfirmation.fromJson(Map<String, dynamic> json) =>
      _$ReturnConfirmationFromJson(json);
}
