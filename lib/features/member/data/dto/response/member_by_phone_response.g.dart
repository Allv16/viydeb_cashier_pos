// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_by_phone_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MemberByPhoneResponse _$MemberByPhoneResponseFromJson(
  Map<String, dynamic> json,
) => _MemberByPhoneResponse(
  message: json['message'] as String,
  member: json['data'] == null
      ? null
      : Member.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MemberByPhoneResponseToJson(
  _MemberByPhoneResponse instance,
) => <String, dynamic>{'message': instance.message, 'data': instance.member};
