import 'package:viydeb_cashier_pos/features/cashier/domain/product_line.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/product_variant.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_requests.freezed.dart';
part 'transaction_requests.g.dart';

@freezed
abstract class TransactionConfirmationRequest
    with _$TransactionConfirmationRequest {
  @JsonSerializable(explicitToJson: true)
  factory TransactionConfirmationRequest({
    @JsonKey(name: 'typed_discount') required double typedDiscount,
    @JsonKey(name: 'products') required List<ProductLineRequest> products,
    @JsonKey(name: 'member_id') String? memberId,
  }) = _TransactionConfirmationRequest;

  factory TransactionConfirmationRequest.fromJson(Map<String, dynamic> json) =>
      _$TransactionConfirmationRequestFromJson(json);
}

@freezed
abstract class TransactionCreateRequest with _$TransactionCreateRequest {
  @JsonSerializable(explicitToJson: true)
  factory TransactionCreateRequest({
    @JsonKey(name: 'products') required List<ProductLineRequest> products,
    @JsonKey(name: 'payment_method') required PaymentMethod paymentMethod,
    @JsonKey(name: 'typed_discount') required double typedDiscount,
    @JsonKey(name: 'amount_paid') required double amountPaid,
    @JsonKey(name: 'store_id') required String storeId,
    @JsonKey(name: 'member_id') String? memberId,
  }) = _TransactionCreateRequest;

  factory TransactionCreateRequest.fromJson(Map<String, dynamic> json) =>
      _$TransactionCreateRequestFromJson(json);
}

@freezed
abstract class ProductLineRequest with _$ProductLineRequest {
  factory ProductLineRequest({
    @JsonKey(name: 'product_id') required String productId,
    @JsonKey(name: 'quantity') required int quantity,
  }) = _ProductLineRequest;

  factory ProductLineRequest.fromJson(Map<String, dynamic> json) =>
      _$ProductLineRequestFromJson(json);

  factory ProductLineRequest.fromProduct(ProductVariant product, int quantity) {
    return ProductLineRequest(productId: product.id, quantity: quantity);
  }

  factory ProductLineRequest.fromProductLine(ProductLine productLine) {
    return ProductLineRequest(
      productId: productLine.product.variant.id,
      quantity: productLine.quantity,
    );
  }
}
