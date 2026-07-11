// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pricing_rule.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PricingRule _$PricingRuleFromJson(Map<String, dynamic> json) => _PricingRule(
  currentPrice: (json['current_price'] as num).toDouble(),
  minimumQuantity: (json['minimum_quantity'] as num).toInt(),
);

Map<String, dynamic> _$PricingRuleToJson(_PricingRule instance) =>
    <String, dynamic>{
      'current_price': instance.currentPrice,
      'minimum_quantity': instance.minimumQuantity,
    };
