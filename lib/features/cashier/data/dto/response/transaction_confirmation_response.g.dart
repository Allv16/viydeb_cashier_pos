// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_confirmation_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TransactionResponse _$TransactionResponseFromJson(Map<String, dynamic> json) =>
    _TransactionResponse(
      message: json['message'] as String,
      transactionConfirmation: TransactionConfirmation.fromJson(
        json['data'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$TransactionResponseToJson(
  _TransactionResponse instance,
) => <String, dynamic>{
  'message': instance.message,
  'data': instance.transactionConfirmation,
};
