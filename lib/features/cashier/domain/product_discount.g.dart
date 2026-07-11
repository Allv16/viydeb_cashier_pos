// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_discount.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductDiscount _$ProductDiscountFromJson(Map<String, dynamic> json) =>
    _ProductDiscount(
      thresholdQuantity: (json['treshold_quantity'] as num).toInt(),
      discountAmount: (json['discount_amount'] as num).toDouble(),
    );

Map<String, dynamic> _$ProductDiscountToJson(_ProductDiscount instance) =>
    <String, dynamic>{
      'treshold_quantity': instance.thresholdQuantity,
      'discount_amount': instance.discountAmount,
    };
