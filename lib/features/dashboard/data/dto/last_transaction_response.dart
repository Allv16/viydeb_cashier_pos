import 'package:viydeb_cashier_pos/features/cashier/domain/reciept.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'last_transaction_response.freezed.dart';
part 'last_transaction_response.g.dart';

@freezed
abstract class LastTransactionResponse with _$LastTransactionResponse {
  factory LastTransactionResponse({
    required String message,
    @JsonKey(name: "data") required Reciept? data,
  }) = _LastTransactionResponse;

  factory LastTransactionResponse.fromJson(Map<String, dynamic> json) =>
      _$LastTransactionResponseFromJson(json);
}
