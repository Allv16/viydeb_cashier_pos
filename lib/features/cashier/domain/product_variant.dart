import 'package:viydeb_cashier_pos/features/cashier/domain/pricing_rule.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/product_discount.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_variant.freezed.dart';
part 'product_variant.g.dart';

@freezed
abstract class ProductVariant with _$ProductVariant {
  factory ProductVariant({
    required String id,
    @JsonKey(name: 'type') String? size,
    required String sku,
    @JsonKey(name: 'pricing_rules') required List<PricingRule> pricingRules,
    @JsonKey(name: 'discount') ProductDiscount? discountedPrice,
  }) = _ProductVariant;

  factory ProductVariant.fromJson(Map<String, dynamic> json) =>
      _$ProductVariantFromJson(json);
}
