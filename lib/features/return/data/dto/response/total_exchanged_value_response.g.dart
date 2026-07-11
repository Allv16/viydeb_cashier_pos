// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'total_exchanged_value_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TotalExchangedValueResponse _$TotalExchangedValueResponseFromJson(
  Map<String, dynamic> json,
) => _TotalExchangedValueResponse(
  message: json['message'] as String,
  totalReturnedValue: TotalValueExchangeLineItem.fromJson(
    json['data'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$TotalExchangedValueResponseToJson(
  _TotalExchangedValueResponse instance,
) => <String, dynamic>{
  'message': instance.message,
  'data': instance.totalReturnedValue.toJson(),
};
