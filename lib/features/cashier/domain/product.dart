// ignore_for_file: invalid_annotation_target

import 'package:viydeb_cashier_pos/features/cashier/domain/product_variant.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'product.freezed.dart';
part 'product.g.dart';

@freezed
abstract class Product with _$Product {
  const Product._();

  factory Product({
    required String id,
    required String name,
    @JsonKey(name: 'min_purchase_quantity') required int minPurchase,
    required String unit,
    required String category,
    required ProductVariant variant,
  }) = _Product;

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);

  double getPrice(int quantity) {
    if (quantity < minPurchase) {
      return 0.0;
    }
    var price = variant.pricingRules.lastWhere(
      (rule) => rule.minimumQuantity <= quantity,
    );
    return price.currentPrice / price.minimumQuantity;
  }
}
