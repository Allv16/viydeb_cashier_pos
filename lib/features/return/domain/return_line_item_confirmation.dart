import 'package:freezed_annotation/freezed_annotation.dart';

part 'return_line_item_confirmation.freezed.dart';
part 'return_line_item_confirmation.g.dart';

@freezed
abstract class ReturnLineItemConfirmation with _$ReturnLineItemConfirmation {
  const ReturnLineItemConfirmation._();

  @JsonSerializable(explicitToJson: true)
  factory ReturnLineItemConfirmation({
    @JsonKey(name: "product_sku") required String productSku,
    @JsonKey(name: "product_name") required String productName,
    @JsonKey(name: "returned_quantity") required int returnedQuantity,
    @JsonKey(name: "price_at_purchase") required double priceAtPurchase,
    @JsonKey(name: "size") String? size,
    @JsonKey(name: "sub_total") required double subTotal,
  }) = _ReturnLineItemConfirmation;

  factory ReturnLineItemConfirmation.fromJson(Map<String, dynamic> json) =>
      _$ReturnLineItemConfirmationFromJson(json);

  String get productDisplayName => productName.split('|').last;

  String get productRecieptName => productName.split('|').first;
}
