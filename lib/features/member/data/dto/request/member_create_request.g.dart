// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_create_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MemberCreateRequest _$MemberCreateRequestFromJson(Map<String, dynamic> json) =>
    _MemberCreateRequest(
      name: json['name'] as String,
      address: json['address'] as String,
      phone: json['phone'] as String,
      birthDate: json['birth_date'] as String,
    );

Map<String, dynamic> _$MemberCreateRequestToJson(
  _MemberCreateRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'address': instance.address,
  'phone': instance.phone,
  'birth_date': instance.birthDate,
};
