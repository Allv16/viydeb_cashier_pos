// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Return _$ReturnFromJson(Map<String, dynamic> json) => _Return(
  id: json['id'] as String,
  date: DateTime.parse(json['date'] as String),
  totalReturnedValue: (json['total_returned_value'] as num).toDouble(),
  totalExchangeValue: (json['total_exchange_value'] as num).toDouble(),
  amountPaid: (json['amount_paid'] as num).toDouble(),
  returnLineItems: (json['return_line_items'] as List<dynamic>)
      .map(
        (e) => ReturnLineItemConfirmation.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  exchangeItems: (json['exchange_items'] as List<dynamic>)
      .map((e) => ExchangeItemConfirmation.fromJson(e as Map<String, dynamic>))
      .toList(),
  shopDiscount: (json['typed_discount'] as num).toDouble(),
  invoiceNumber: json['invoice_number'] as String,
  change: (json['change'] as num).toDouble(),
  deficit: (json['deficit'] as num).toDouble(),
  underpaid: (json['underpaid'] as num).toDouble(),
  rounding: (json['rounding'] as num).toDouble(),
  paymentMethod: $enumDecode(_$PaymentMethodEnumMap, json['payment_method']),
  transactionId: json['transaction_id'] as String,
  member: json['member'] == null
      ? null
      : Member.fromJson(json['member'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ReturnToJson(_Return instance) => <String, dynamic>{
  'id': instance.id,
  'date': instance.date.toIso8601String(),
  'total_returned_value': instance.totalReturnedValue,
  'total_exchange_value': instance.totalExchangeValue,
  'amount_paid': instance.amountPaid,
  'return_line_items': instance.returnLineItems.map((e) => e.toJson()).toList(),
  'exchange_items': instance.exchangeItems.map((e) => e.toJson()).toList(),
  'typed_discount': instance.shopDiscount,
  'invoice_number': instance.invoiceNumber,
  'change': instance.change,
  'deficit': instance.deficit,
  'underpaid': instance.underpaid,
  'rounding': instance.rounding,
  'payment_method': _$PaymentMethodEnumMap[instance.paymentMethod]!,
  'transaction_id': instance.transactionId,
  'member': instance.member?.toJson(),
};

const _$PaymentMethodEnumMap = {
  PaymentMethod.Cash: 'Cash',
  PaymentMethod.BankTransfer: 'BankTransfer',
  PaymentMethod.Qris: 'Qris',
};
