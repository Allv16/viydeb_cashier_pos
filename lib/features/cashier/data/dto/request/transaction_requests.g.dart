// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_requests.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TransactionConfirmationRequest _$TransactionConfirmationRequestFromJson(
  Map<String, dynamic> json,
) => _TransactionConfirmationRequest(
  typedDiscount: (json['typed_discount'] as num).toDouble(),
  products: (json['products'] as List<dynamic>)
      .map((e) => ProductLineRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
  memberId: json['member_id'] as String?,
);

Map<String, dynamic> _$TransactionConfirmationRequestToJson(
  _TransactionConfirmationRequest instance,
) => <String, dynamic>{
  'typed_discount': instance.typedDiscount,
  'products': instance.products.map((e) => e.toJson()).toList(),
  'member_id': instance.memberId,
};

_TransactionCreateRequest _$TransactionCreateRequestFromJson(
  Map<String, dynamic> json,
) => _TransactionCreateRequest(
  products: (json['products'] as List<dynamic>)
      .map((e) => ProductLineRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
  paymentMethod: $enumDecode(_$PaymentMethodEnumMap, json['payment_method']),
  typedDiscount: (json['typed_discount'] as num).toDouble(),
  amountPaid: (json['amount_paid'] as num).toDouble(),
  storeId: json['store_id'] as String,
  memberId: json['member_id'] as String?,
);

Map<String, dynamic> _$TransactionCreateRequestToJson(
  _TransactionCreateRequest instance,
) => <String, dynamic>{
  'products': instance.products.map((e) => e.toJson()).toList(),
  'payment_method': _$PaymentMethodEnumMap[instance.paymentMethod]!,
  'typed_discount': instance.typedDiscount,
  'amount_paid': instance.amountPaid,
  'store_id': instance.storeId,
  'member_id': instance.memberId,
};

const _$PaymentMethodEnumMap = {
  PaymentMethod.Cash: 'Cash',
  PaymentMethod.BankTransfer: 'BankTransfer',
  PaymentMethod.Qris: 'Qris',
};

_ProductLineRequest _$ProductLineRequestFromJson(Map<String, dynamic> json) =>
    _ProductLineRequest(
      productId: json['product_id'] as String,
      quantity: (json['quantity'] as num).toInt(),
    );

Map<String, dynamic> _$ProductLineRequestToJson(_ProductLineRequest instance) =>
    <String, dynamic>{
      'product_id': instance.productId,
      'quantity': instance.quantity,
    };
