// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exchange_item_confirmation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExchangeItemConfirmation _$ExchangeItemConfirmationFromJson(
  Map<String, dynamic> json,
) => _ExchangeItemConfirmation(
  productSku: json['product_sku'] as String,
  productName: json['product_name'] as String,
  quantity: (json['quantity'] as num).toInt(),
  price: (json['price'] as num).toDouble(),
  size: json['size'] as String?,
  subTotal: (json['sub_total'] as num).toDouble(),
);

Map<String, dynamic> _$ExchangeItemConfirmationToJson(
  _ExchangeItemConfirmation instance,
) => <String, dynamic>{
  'product_sku': instance.productSku,
  'product_name': instance.productName,
  'quantity': instance.quantity,
  'price': instance.price,
  'size': instance.size,
  'sub_total': instance.subTotal,
};
