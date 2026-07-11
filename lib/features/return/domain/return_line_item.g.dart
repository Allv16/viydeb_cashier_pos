// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_line_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReturnLineItem _$ReturnLineItemFromJson(Map<String, dynamic> json) =>
    _ReturnLineItem(
      lineItemId: json['line_item_id'] as String,
      quantity: (json['returned_quantity'] as num).toInt(),
    );

Map<String, dynamic> _$ReturnLineItemToJson(_ReturnLineItem instance) =>
    <String, dynamic>{
      'line_item_id': instance.lineItemId,
      'returned_quantity': instance.quantity,
    };
