import 'package:viydeb_cashier_pos/features/expense/domain/expense.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'expense_response.freezed.dart';
part 'expense_response.g.dart';

@freezed
abstract class ExpenseResponse with _$ExpenseResponse {
  factory ExpenseResponse({
    required String message,
    @JsonKey(name: 'data') required List<Expense> expenses,
  }) = _ExpenseResponse;

  factory ExpenseResponse.fromJson(Map<String, dynamic> json) =>
      _$ExpenseResponseFromJson(json);
}
