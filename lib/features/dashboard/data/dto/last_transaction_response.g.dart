// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'last_transaction_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LastTransactionResponse _$LastTransactionResponseFromJson(
  Map<String, dynamic> json,
) => _LastTransactionResponse(
  message: json['message'] as String,
  data: json['data'] == null
      ? null
      : Reciept.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$LastTransactionResponseToJson(
  _LastTransactionResponse instance,
) => <String, dynamic>{'message': instance.message, 'data': instance.data};
