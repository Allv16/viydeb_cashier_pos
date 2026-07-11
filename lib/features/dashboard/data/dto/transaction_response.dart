import 'package:viydeb_cashier_pos/core/utils/pagination.dart';
import 'package:viydeb_cashier_pos/features/dashboard/domain/transaction.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_response.freezed.dart';
part 'transaction_response.g.dart';

@freezed
abstract class TransactionResponse with _$TransactionResponse {
  factory TransactionResponse({
    required String message,
    @JsonKey(name: 'data') required List<Transaction> transactions,
    @Default(null) Pagination? pagination,
  }) = _TransactionResponse;

  factory TransactionResponse.fromJson(Map<String, dynamic> json) =>
      _$TransactionResponseFromJson(json);

  factory TransactionResponse.fromJsonWithHeader(
    Map<String, dynamic> json,
    Map<String, List<String>> headers,
  ) {
    final pagination = Pagination.fromHeader(headers);
    return TransactionResponse.fromJson(json).copyWith(pagination: pagination);
  }
}
