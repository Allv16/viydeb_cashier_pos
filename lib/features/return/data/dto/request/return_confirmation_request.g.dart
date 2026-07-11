// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_confirmation_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReturnConfirmationRequest _$ReturnConfirmationRequestFromJson(
  Map<String, dynamic> json,
) => _ReturnConfirmationRequest(
  transactionId: json['transaction_id'] as String,
  returnLineItems: (json['returned_line_items'] as List<dynamic>)
      .map((e) => ReturnLineItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  exchangeItems: (json['exchange_items'] as List<dynamic>)
      .map((e) => ProductLineRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
  shopDiscount: (json['typed_discount'] as num).toDouble(),
  storeId: json['store_id'] as String,
);

Map<String, dynamic> _$ReturnConfirmationRequestToJson(
  _ReturnConfirmationRequest instance,
) => <String, dynamic>{
  'transaction_id': instance.transactionId,
  'returned_line_items': instance.returnLineItems
      .map((e) => e.toJson())
      .toList(),
  'exchange_items': instance.exchangeItems.map((e) => e.toJson()).toList(),
  'typed_discount': instance.shopDiscount,
  'store_id': instance.storeId,
};
