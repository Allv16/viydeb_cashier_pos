import 'package:viydeb_cashier_pos/features/cashier/data/dto/request/transaction_requests.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return_line_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_return_request.freezed.dart';
part 'create_return_request.g.dart';

@freezed
abstract class CreateReturnRequest with _$CreateReturnRequest {
  @JsonSerializable(explicitToJson: true)
  factory CreateReturnRequest({
    @JsonKey(name: "transaction_id") required String transactionId,
    @JsonKey(name: 'returned_line_items')
    required List<ReturnLineItem> returnLineItems,
    @JsonKey(name: 'exchange_items')
    required List<ProductLineRequest> exchangeItems,
    @JsonKey(name: 'typed_discount') required double shopDiscount,
    @JsonKey(name: 'amount_paid') required double amountPaid,
    @JsonKey(name: 'payment_method') required PaymentMethod paymentMethod,
    @JsonKey(name: 'store_id') required String storeId,
  }) = _CreateReturnRequest;

  factory CreateReturnRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateReturnRequestFromJson(json);
}
