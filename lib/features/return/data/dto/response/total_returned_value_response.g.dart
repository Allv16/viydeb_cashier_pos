// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'total_returned_value_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TotalReturnedValueResponse _$TotalReturnedValueResponseFromJson(
  Map<String, dynamic> json,
) => _TotalReturnedValueResponse(
  message: json['message'] as String,
  totalReturnedValue: TotalValueReturnLineItems.fromJson(
    json['data'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$TotalReturnedValueResponseToJson(
  _TotalReturnedValueResponse instance,
) => <String, dynamic>{
  'message': instance.message,
  'data': instance.totalReturnedValue.toJson(),
};
