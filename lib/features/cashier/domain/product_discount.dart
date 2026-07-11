import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_discount.freezed.dart';
part 'product_discount.g.dart';

@freezed
abstract class ProductDiscount with _$ProductDiscount {
  factory ProductDiscount({
    @JsonKey(name: 'treshold_quantity') required int thresholdQuantity,
    @JsonKey(name: 'discount_amount') required double discountAmount,
  }) = _ProductDiscount;

  factory ProductDiscount.fromJson(Map<String, dynamic> json) =>
      _$ProductDiscountFromJson(json);
}
