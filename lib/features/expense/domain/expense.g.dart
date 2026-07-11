// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Expense _$ExpenseFromJson(Map<String, dynamic> json) => _Expense(
  date: json['date'] as String,
  amount: (json['amount'] as num).toDouble(),
  reason: json['reason'] as String,
);

Map<String, dynamic> _$ExpenseToJson(_Expense instance) => <String, dynamic>{
  'date': instance.date,
  'amount': instance.amount,
  'reason': instance.reason,
};
