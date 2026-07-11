// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_create_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExpenseCreateRequest _$ExpenseCreateRequestFromJson(
  Map<String, dynamic> json,
) => _ExpenseCreateRequest(
  date: json['date'] as String,
  reason: json['reason'] as String,
  amount: (json['amount'] as num).toDouble(),
  storeId: json['store_id'] as String,
);

Map<String, dynamic> _$ExpenseCreateRequestToJson(
  _ExpenseCreateRequest instance,
) => <String, dynamic>{
  'date': instance.date,
  'reason': instance.reason,
  'amount': instance.amount,
  'store_id': instance.storeId,
};
