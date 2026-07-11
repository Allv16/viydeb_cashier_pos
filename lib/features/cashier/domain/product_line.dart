import 'package:viydeb_cashier_pos/features/cashier/domain/product.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_line.freezed.dart';
part 'product_line.g.dart';

@freezed
abstract class ProductLine with _$ProductLine {
  const ProductLine._();

  factory ProductLine({
    required Product product,
    required int quantity,
    @JsonKey(name: 'price_at_purchase') required double priceAtPurchase,
    @JsonKey(name: 'sub_total') required double subTotal,
  }) = _ProductLine;

  factory ProductLine.fromJson(Map<String, dynamic> json) =>
      _$ProductLineFromJson(json);

  double getSubtotal() => quantity * product.getPrice(quantity);
  bool get isValid => quantity > 0 && quantity >= product.minPurchase;
}
