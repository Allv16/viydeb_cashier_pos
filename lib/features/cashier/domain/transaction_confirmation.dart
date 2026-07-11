import 'package:viydeb_cashier_pos/features/cashier/domain/product_line.dart';
import 'package:viydeb_cashier_pos/features/member/domain/member.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_confirmation.freezed.dart';
part 'transaction_confirmation.g.dart';

@freezed
abstract class TransactionConfirmation with _$TransactionConfirmation {
  factory TransactionConfirmation({
    @JsonKey(name: 'typed_discount') required double typedDiscount,
    @JsonKey(name: 'rounding') required double rounding,
    @JsonKey(name: 'total_amount') required double totalAmount,
    @JsonKey(name: 'total_price') required double totalPrice,
    @JsonKey(name: 'line_items') required List<ProductLine> lineItems,
    @JsonKey(name: 'member') Member? member,
  }) = _TransactionConfirmation;

  factory TransactionConfirmation.fromJson(Map<String, dynamic> json) =>
      _$TransactionConfirmationFromJson(json);
}
