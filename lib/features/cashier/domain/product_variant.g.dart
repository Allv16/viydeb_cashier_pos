// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_variant.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductVariant _$ProductVariantFromJson(Map<String, dynamic> json) =>
    _ProductVariant(
      id: json['id'] as String,
      size: json['type'] as String?,
      sku: json['sku'] as String,
      pricingRules: (json['pricing_rules'] as List<dynamic>)
          .map((e) => PricingRule.fromJson(e as Map<String, dynamic>))
          .toList(),
      discountedPrice: json['discount'] == null
          ? null
          : ProductDiscount.fromJson(json['discount'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ProductVariantToJson(_ProductVariant instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.size,
      'sku': instance.sku,
      'pricing_rules': instance.pricingRules,
      'discount': instance.discountedPrice,
    };
