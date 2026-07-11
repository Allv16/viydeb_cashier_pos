// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StoreResponse _$StoreResponseFromJson(Map<String, dynamic> json) =>
    _StoreResponse(
      message: json['message'] as String,
      stores: (json['data'] as List<dynamic>?)
          ?.map((e) => Store.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StoreResponseToJson(_StoreResponse instance) =>
    <String, dynamic>{'message': instance.message, 'data': instance.stores};
