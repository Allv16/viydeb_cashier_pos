// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'total_returned_value_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TotalReturnedValueRequest _$TotalReturnedValueRequestFromJson(
  Map<String, dynamic> json,
) => _TotalReturnedValueRequest(
  returnLineItems: (json['returned_line_items'] as List<dynamic>)
      .map((e) => ReturnLineItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$TotalReturnedValueRequestToJson(
  _TotalReturnedValueRequest instance,
) => <String, dynamic>{
  'returned_line_items': instance.returnLineItems
      .map((e) => e.toJson())
      .toList(),
};
