import 'package:viydeb_cashier_pos/features/cashier/data/dto/request/transaction_requests.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return_line_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'return_confirmation_request.freezed.dart';
part 'return_confirmation_request.g.dart';

@freezed
abstract class ReturnConfirmationRequest with _$ReturnConfirmationRequest {
  @JsonSerializable(explicitToJson: true)
  factory ReturnConfirmationRequest({
    @JsonKey(name: "transaction_id") required String transactionId,
    @JsonKey(name: 'returned_line_items')
    required List<ReturnLineItem> returnLineItems,
    @JsonKey(name: 'exchange_items')
    required List<ProductLineRequest> exchangeItems,
    @JsonKey(name: 'typed_discount') required double shopDiscount,
    @JsonKey(name: 'store_id') required String storeId,
  }) = _ReturnConfirmationRequest;

  factory ReturnConfirmationRequest.fromJson(Map<String, dynamic> json) =>
      _$ReturnConfirmationRequestFromJson(json);
}
