// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Member _$MemberFromJson(Map<String, dynamic> json) => _Member(
  id: json['id'] as String,
  name: json['name'] as String,
  address: json['address'] as String,
  phone: json['phone'] as String,
  createdBy: json['created_by'] == null
      ? null
      : CreatedByUser.fromJson(json['created_by'] as Map<String, dynamic>),
  createdAt: json['created_at'] as String,
  birthDate: json['birth_date'] as String,
);

Map<String, dynamic> _$MemberToJson(_Member instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'address': instance.address,
  'phone': instance.phone,
  'created_by': instance.createdBy,
  'created_at': instance.createdAt,
  'birth_date': instance.birthDate,
};
