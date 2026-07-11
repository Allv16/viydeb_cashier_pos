// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_line.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductLine _$ProductLineFromJson(Map<String, dynamic> json) => _ProductLine(
  product: Product.fromJson(json['product'] as Map<String, dynamic>),
  quantity: (json['quantity'] as num).toInt(),
  priceAtPurchase: (json['price_at_purchase'] as num).toDouble(),
  subTotal: (json['sub_total'] as num).toDouble(),
);

Map<String, dynamic> _$ProductLineToJson(_ProductLine instance) =>
    <String, dynamic>{
      'product': instance.product,
      'quantity': instance.quantity,
      'price_at_purchase': instance.priceAtPurchase,
      'sub_total': instance.subTotal,
    };
