// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_confirmation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReturnConfirmation _$ReturnConfirmationFromJson(Map<String, dynamic> json) =>
    _ReturnConfirmation(
      returnLineItems: (json['return_line_items'] as List<dynamic>)
          .map(
            (e) =>
                ReturnLineItemConfirmation.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      exchangeItems: (json['exchange_items'] as List<dynamic>)
          .map(
            (e) => ExchangeItemConfirmation.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      totalReturnedValue: (json['total_return_value'] as num).toDouble(),
      totalExchangeValue: (json['total_exchange_value'] as num).toDouble(),
      shopDiscount: (json['discount'] as num).toDouble(),
      deficit: (json['deficit'] as num).toDouble(),
      underpaid: (json['underpaid'] as num).toDouble(),
      rounding: (json['rounding'] as num).toDouble(),
    );

Map<String, dynamic> _$ReturnConfirmationToJson(_ReturnConfirmation instance) =>
    <String, dynamic>{
      'return_line_items': instance.returnLineItems,
      'exchange_items': instance.exchangeItems,
      'total_return_value': instance.totalReturnedValue,
      'total_exchange_value': instance.totalExchangeValue,
      'discount': instance.shopDiscount,
      'deficit': instance.deficit,
      'underpaid': instance.underpaid,
      'rounding': instance.rounding,
    };
