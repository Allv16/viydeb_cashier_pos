// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExpenseSummary _$ExpenseSummaryFromJson(Map<String, dynamic> json) =>
    _ExpenseSummary(
      totalExpense: (json['total_expense'] as num).toDouble(),
      expenseCount: (json['expense_count'] as num).toInt(),
    );

Map<String, dynamic> _$ExpenseSummaryToJson(_ExpenseSummary instance) =>
    <String, dynamic>{
      'total_expense': instance.totalExpense,
      'expense_count': instance.expenseCount,
    };
