// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReturnResponse _$ReturnResponseFromJson(Map<String, dynamic> json) =>
    _ReturnResponse(
      message: json['message'] as String,
      returns: (json['data'] as List<dynamic>)
          .map((e) => Return.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ReturnResponseToJson(_ReturnResponse instance) =>
    <String, dynamic>{'message': instance.message, 'data': instance.returns};
