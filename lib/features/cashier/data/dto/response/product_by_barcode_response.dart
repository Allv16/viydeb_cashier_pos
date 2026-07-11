import 'package:viydeb_cashier_pos/features/cashier/domain/product.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_by_barcode_response.freezed.dart';
part 'product_by_barcode_response.g.dart';

@freezed
abstract class ProductByBarcodeResponse with _$ProductByBarcodeResponse {
  factory ProductByBarcodeResponse({
    required String message,
    @JsonKey(name: 'data') required Product product,
  }) = _ProductByBarcodeResponse;

  factory ProductByBarcodeResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductByBarcodeResponseFromJson(json);
}
