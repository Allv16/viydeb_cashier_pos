import 'package:freezed_annotation/freezed_annotation.dart';

part 'exchange_item_confirmation.freezed.dart';
part 'exchange_item_confirmation.g.dart';

@freezed
abstract class ExchangeItemConfirmation with _$ExchangeItemConfirmation {
  const ExchangeItemConfirmation._();
  @JsonSerializable(explicitToJson: true)
  factory ExchangeItemConfirmation({
    @JsonKey(name: "product_sku") required String productSku,
    @JsonKey(name: "product_name") required String productName,
    @JsonKey(name: "quantity") required int quantity,
    @JsonKey(name: "price") required double price,
    @JsonKey(name: "size") String? size,
    @JsonKey(name: "sub_total") required double subTotal,
  }) = _ExchangeItemConfirmation;

  factory ExchangeItemConfirmation.fromJson(Map<String, dynamic> json) =>
      _$ExchangeItemConfirmationFromJson(json);

  String get productDisplayName => productName.split('|').last;

  String get productRecieptName => productName.split('|').first;
}
