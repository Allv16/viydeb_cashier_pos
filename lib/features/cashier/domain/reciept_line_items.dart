import 'package:freezed_annotation/freezed_annotation.dart';

part 'reciept_line_items.freezed.dart';
part 'reciept_line_items.g.dart';

@freezed
abstract class RecieptLineItems with _$RecieptLineItems {
  const RecieptLineItems._();
  factory RecieptLineItems({
    @JsonKey(name: 'id') required String id,
    @JsonKey(name: 'product_sku') required String productSku,
    required double amount,
    required int quantity,
    @JsonKey(name: 'product_name') required String productName,
    @JsonKey(name: 'price_at_purchase') required double priceAtPurchase,
    required String size,
  }) = _RecieptLineItems;

  factory RecieptLineItems.fromJson(Map<String, dynamic> json) =>
      _$RecieptLineItemsFromJson(json);

  String get productDisplayName => productName.split('|').last;

  String get productRecieptName => productName.split('|').first;
}
