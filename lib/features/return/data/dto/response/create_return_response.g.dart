// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_return_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateReturnResponse _$CreateReturnResponseFromJson(
  Map<String, dynamic> json,
) => _CreateReturnResponse(
  message: json['message'] as String? ?? '',
  returnObj: Return.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CreateReturnResponseToJson(
  _CreateReturnResponse instance,
) => <String, dynamic>{
  'message': instance.message,
  'data': instance.returnObj.toJson(),
};
