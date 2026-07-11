// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardSummary _$DashboardSummaryFromJson(Map<String, dynamic> json) =>
    _DashboardSummary(
      transactionSummary: TransactionSummary.fromJson(
        json['transaction_summary'] as Map<String, dynamic>,
      ),
      expenseSummary: ExpenseSummary.fromJson(
        json['expense_summary'] as Map<String, dynamic>,
      ),
      returnSummary: ReturnSummary.fromJson(
        json['return_summary'] as Map<String, dynamic>,
      ),
      netIncomeByCash: (json['net_income_by_cash'] as num).toDouble(),
    );

Map<String, dynamic> _$DashboardSummaryToJson(_DashboardSummary instance) =>
    <String, dynamic>{
      'transaction_summary': instance.transactionSummary,
      'expense_summary': instance.expenseSummary,
      'return_summary': instance.returnSummary,
      'net_income_by_cash': instance.netIncomeByCash,
    };
