import 'package:viydeb_cashier_pos/features/dashboard/domain/transaction.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_transaction_by_invoice_response.freezed.dart';
part 'get_transaction_by_invoice_response.g.dart';

@freezed
abstract class GetTransactionByInvoiceResponse
    with _$GetTransactionByInvoiceResponse {
  factory GetTransactionByInvoiceResponse({
    required String message,
    @JsonKey(name: 'data') required Transaction transactions,
  }) = _GetTransactionByInvoiceResponse;

  factory GetTransactionByInvoiceResponse.fromJson(Map<String, dynamic> json) =>
      _$GetTransactionByInvoiceResponseFromJson(json);
}
