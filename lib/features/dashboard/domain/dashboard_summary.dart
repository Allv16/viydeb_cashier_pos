import 'package:viydeb_cashier_pos/features/dashboard/domain/expense_summary.dart';
import 'package:viydeb_cashier_pos/features/dashboard/domain/return_summary.dart';
import 'package:viydeb_cashier_pos/features/dashboard/domain/transaction_summary.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_summary.freezed.dart';
part 'dashboard_summary.g.dart';

@freezed
abstract class DashboardSummary with _$DashboardSummary {
  factory DashboardSummary({
    @JsonKey(name: "transaction_summary")
    required TransactionSummary transactionSummary,
    @JsonKey(name: "expense_summary") required ExpenseSummary expenseSummary,
    @JsonKey(name: "return_summary") required ReturnSummary returnSummary,
    @JsonKey(name: "net_income_by_cash") required double netIncomeByCash,
  }) = _DashboardSummary;

  factory DashboardSummary.fromJson(Map<String, dynamic> json) =>
      _$DashboardSummaryFromJson(json);
}
