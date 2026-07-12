import 'package:viydeb_cashier_pos/features/cashier/domain/reciept_line_items.dart';
import 'package:viydeb_cashier_pos/features/member/domain/member.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'reciept.freezed.dart';
part 'reciept.g.dart';

@freezed
abstract class Reciept with _$Reciept {
  factory Reciept({
    @JsonKey(name: 'transaction_id') required String transactionId,
    @JsonKey(name: 'invoice_number') required String invoiceNumber,
    @JsonKey(name: 'total_amount') required double totalAmount,
    @JsonKey(name: 'amount_paid') required double amountPaid,
    required double change,
    @JsonKey(name: 'typed_discount') required double typedDiscount,
    @JsonKey(name: 'store_name') required String storeName,
    @JsonKey(name: 'transaction_date') required DateTime transactionDate,
    @JsonKey(name: 'sub_total') required double subTotal,
    @JsonKey(name: 'line_items') required List<RecieptLineItems> lineItems,
    @JsonKey(name: 'return') Return? returnData,
    @JsonKey(name: 'payment_method') required PaymentMethod paymentMethod,
    @JsonKey(name: 'rounding') required double rounding,
    @JsonKey(name: 'member') Member? member,
  }) = _Reciept;

  factory Reciept.fromJson(Map<String, dynamic> json) =>
      _$RecieptFromJson(json);
}
