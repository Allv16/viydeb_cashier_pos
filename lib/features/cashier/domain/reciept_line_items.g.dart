// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reciept_line_items.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RecieptLineItems _$RecieptLineItemsFromJson(Map<String, dynamic> json) =>
    _RecieptLineItems(
      id: json['id'] as String,
      productSku: json['product_sku'] as String,
      amount: (json['amount'] as num).toDouble(),
      quantity: (json['quantity'] as num).toInt(),
      productName: json['product_name'] as String,
      priceAtPurchase: (json['price_at_purchase'] as num).toDouble(),
      size: json['size'] as String,
    );

Map<String, dynamic> _$RecieptLineItemsToJson(_RecieptLineItems instance) =>
    <String, dynamic>{
      'id': instance.id,
      'product_sku': instance.productSku,
      'amount': instance.amount,
      'quantity': instance.quantity,
      'product_name': instance.productName,
      'price_at_purchase': instance.priceAtPurchase,
      'size': instance.size,
    };
