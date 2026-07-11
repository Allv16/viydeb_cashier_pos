// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_transaction_by_invoice_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GetTransactionByInvoiceResponse _$GetTransactionByInvoiceResponseFromJson(
  Map<String, dynamic> json,
) => _GetTransactionByInvoiceResponse(
  message: json['message'] as String,
  transactions: Transaction.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetTransactionByInvoiceResponseToJson(
  _GetTransactionByInvoiceResponse instance,
) => <String, dynamic>{
  'message': instance.message,
  'data': instance.transactions,
};
