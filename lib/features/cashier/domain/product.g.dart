// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Product _$ProductFromJson(Map<String, dynamic> json) => _Product(
  id: json['id'] as String,
  name: json['name'] as String,
  minPurchase: (json['min_purchase_quantity'] as num).toInt(),
  unit: json['unit'] as String,
  category: json['category'] as String,
  variant: ProductVariant.fromJson(json['variant'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ProductToJson(_Product instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'min_purchase_quantity': instance.minPurchase,
  'unit': instance.unit,
  'category': instance.category,
  'variant': instance.variant,
};
