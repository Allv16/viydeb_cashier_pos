// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExpenseResponse _$ExpenseResponseFromJson(Map<String, dynamic> json) =>
    _ExpenseResponse(
      message: json['message'] as String,
      expenses: (json['data'] as List<dynamic>)
          .map((e) => Expense.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ExpenseResponseToJson(_ExpenseResponse instance) =>
    <String, dynamic>{'message': instance.message, 'data': instance.expenses};
