// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reciept_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReciptResponse _$ReciptResponseFromJson(Map<String, dynamic> json) =>
    _ReciptResponse(
      message: json['message'] as String,
      reciept: Reciept.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ReciptResponseToJson(_ReciptResponse instance) =>
    <String, dynamic>{'message': instance.message, 'data': instance.reciept};
