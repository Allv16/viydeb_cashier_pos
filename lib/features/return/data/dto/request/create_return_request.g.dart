// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_return_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateReturnRequest _$CreateReturnRequestFromJson(Map<String, dynamic> json) =>
    _CreateReturnRequest(
      transactionId: json['transaction_id'] as String,
      returnLineItems: (json['returned_line_items'] as List<dynamic>)
          .map((e) => ReturnLineItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      exchangeItems: (json['exchange_items'] as List<dynamic>)
          .map((e) => ProductLineRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
      shopDiscount: (json['typed_discount'] as num).toDouble(),
      amountPaid: (json['amount_paid'] as num).toDouble(),
      paymentMethod: $enumDecode(
        _$PaymentMethodEnumMap,
        json['payment_method'],
      ),
      storeId: json['store_id'] as String,
    );

Map<String, dynamic> _$CreateReturnRequestToJson(
  _CreateReturnRequest instance,
) => <String, dynamic>{
  'transaction_id': instance.transactionId,
  'returned_line_items': instance.returnLineItems
      .map((e) => e.toJson())
      .toList(),
  'exchange_items': instance.exchangeItems.map((e) => e.toJson()).toList(),
  'typed_discount': instance.shopDiscount,
  'amount_paid': instance.amountPaid,
  'payment_method': _$PaymentMethodEnumMap[instance.paymentMethod]!,
  'store_id': instance.storeId,
};

const _$PaymentMethodEnumMap = {
  PaymentMethod.Cash: 'Cash',
  PaymentMethod.BankTransfer: 'BankTransfer',
  PaymentMethod.Qris: 'Qris',
};
