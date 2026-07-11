// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_line_item_confirmation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReturnLineItemConfirmation _$ReturnLineItemConfirmationFromJson(
  Map<String, dynamic> json,
) => _ReturnLineItemConfirmation(
  productSku: json['product_sku'] as String,
  productName: json['product_name'] as String,
  returnedQuantity: (json['returned_quantity'] as num).toInt(),
  priceAtPurchase: (json['price_at_purchase'] as num).toDouble(),
  size: json['size'] as String?,
  subTotal: (json['sub_total'] as num).toDouble(),
);

Map<String, dynamic> _$ReturnLineItemConfirmationToJson(
  _ReturnLineItemConfirmation instance,
) => <String, dynamic>{
  'product_sku': instance.productSku,
  'product_name': instance.productName,
  'returned_quantity': instance.returnedQuantity,
  'price_at_purchase': instance.priceAtPurchase,
  'size': instance.size,
  'sub_total': instance.subTotal,
};
