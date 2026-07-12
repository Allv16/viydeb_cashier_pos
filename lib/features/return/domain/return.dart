import 'package:viydeb_cashier_pos/features/member/domain/member.dart';
import 'package:viydeb_cashier_pos/features/return/domain/exchange_item_confirmation.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return_line_item_confirmation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'return.freezed.dart';
part 'return.g.dart';

@freezed
abstract class Return with _$Return {
  @JsonSerializable(explicitToJson: true)
  const factory Return({
    @JsonKey(name: "id") required String id,
    @JsonKey(name: 'date') required DateTime date,
    @JsonKey(name: 'total_returned_value') required double totalReturnedValue,
    @JsonKey(name: 'total_exchange_value') required double totalExchangeValue,
    @JsonKey(name: 'amount_paid') required double amountPaid,
    @JsonKey(name: 'return_line_items')
    required List<ReturnLineItemConfirmation> returnLineItems,
    @JsonKey(name: 'exchange_items')
    required List<ExchangeItemConfirmation> exchangeItems,
    @JsonKey(name: 'typed_discount') required double shopDiscount,
    @JsonKey(name: "invoice_number") required String invoiceNumber,
    @JsonKey(name: 'change') required double change,
    @JsonKey(name: 'deficit') required double deficit,
    @JsonKey(name: 'underpaid') required double underpaid,
    @JsonKey(name: 'rounding') required double rounding,
    @JsonKey(name: 'payment_method') required PaymentMethod paymentMethod,
    @JsonKey(name: 'transaction_id') required String transactionId,
    @JsonKey(name: 'member') Member? member,
  }) = _Return;

  factory Return.fromJson(Map<String, dynamic> json) => _$ReturnFromJson(json);
}
