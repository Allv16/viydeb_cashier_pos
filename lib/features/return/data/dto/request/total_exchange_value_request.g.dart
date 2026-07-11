// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'total_exchange_value_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TotalExchangeValueRequest _$TotalExchangeValueRequestFromJson(
  Map<String, dynamic> json,
) => _TotalExchangeValueRequest(
  productLine: (json['products'] as List<dynamic>)
      .map((e) => ProductLineRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$TotalExchangeValueRequestToJson(
  _TotalExchangeValueRequest instance,
) => <String, dynamic>{
  'products': instance.productLine.map((e) => e.toJson()).toList(),
};
