import 'package:viydeb_cashier_pos/features/cashier/domain/product.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'products_response.freezed.dart';
part 'products_response.g.dart';

@freezed
abstract class ProductsResponse with _$ProductsResponse {
  factory ProductsResponse({
    required String message,
    @JsonKey(name: 'data') List<Product>? products,
  }) = _ProductsResponse;

  factory ProductsResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductsResponseFromJson(json);
}
