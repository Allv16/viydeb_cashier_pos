import 'package:viydeb_cashier_pos/features/cashier/domain/transaction_confirmation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_confirmation_response.freezed.dart';
part 'transaction_confirmation_response.g.dart';

@freezed
abstract class TransactionConfirmationResponse
    with _$TransactionConfirmationResponse {
  factory TransactionConfirmationResponse({
    required String message,
    @JsonKey(name: 'data')
    required TransactionConfirmation transactionConfirmation,
  }) = _TransactionResponse;

  factory TransactionConfirmationResponse.fromJson(Map<String, dynamic> json) =>
      _$TransactionConfirmationResponseFromJson(json);
}
