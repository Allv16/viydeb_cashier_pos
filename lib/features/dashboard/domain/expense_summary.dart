import 'package:freezed_annotation/freezed_annotation.dart';

part 'expense_summary.freezed.dart';
part 'expense_summary.g.dart';

@freezed
abstract class ExpenseSummary with _$ExpenseSummary {
  factory ExpenseSummary({
    @JsonKey(name: "total_expense") required double totalExpense,
    @JsonKey(name: "expense_count") required int expenseCount,
  }) = _ExpenseSummary;

  factory ExpenseSummary.fromJson(Map<String, dynamic> json) =>
      _$ExpenseSummaryFromJson(json);
}
