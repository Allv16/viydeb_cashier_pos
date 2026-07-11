// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MemberResponse _$MemberResponseFromJson(Map<String, dynamic> json) =>
    _MemberResponse(
      message: json['message'] as String,
      members: (json['data'] as List<dynamic>?)
          ?.map((e) => Member.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MemberResponseToJson(_MemberResponse instance) =>
    <String, dynamic>{'message': instance.message, 'data': instance.members};
