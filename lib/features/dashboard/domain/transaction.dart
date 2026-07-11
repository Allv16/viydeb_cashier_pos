import 'package:viydeb_cashier_pos/core/utils/date_utils.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction.freezed.dart';
part 'transaction.g.dart';

@freezed
abstract class Transaction with _$Transaction {
  factory Transaction({
    required String id,
    @JsonKey(name: "transaction_date", fromJson: parseDateTimeFromJson)
    required DateTime transactionDate,
    @JsonKey(name: "invoice_number") required String invoiceNumber,
    @JsonKey(name: "total_amount") required double totalAmount,
    @JsonKey(name: "amount_paid") required double amountPaid,
    @JsonKey(name: "typed_discount") required double typedDiscount,
    @JsonKey(name: "item_count") required int itemCount,
    @JsonKey(name: "payment_method") required PaymentMethod paymentMethod,
  }) = _Transaction;

  factory Transaction.fromJson(Map<String, dynamic> json) =>
      _$TransactionFromJson(json);
}
