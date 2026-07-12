// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reciept.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Reciept _$RecieptFromJson(Map<String, dynamic> json) => _Reciept(
  transactionId: json['transaction_id'] as String,
  invoiceNumber: json['invoice_number'] as String,
  totalAmount: (json['total_amount'] as num).toDouble(),
  amountPaid: (json['amount_paid'] as num).toDouble(),
  change: (json['change'] as num).toDouble(),
  typedDiscount: (json['typed_discount'] as num).toDouble(),
  storeName: json['store_name'] as String,
  transactionDate: DateTime.parse(json['transaction_date'] as String),
  subTotal: (json['sub_total'] as num).toDouble(),
  lineItems: (json['line_items'] as List<dynamic>)
      .map((e) => RecieptLineItems.fromJson(e as Map<String, dynamic>))
      .toList(),
  returnData: json['return'] == null
      ? null
      : Return.fromJson(json['return'] as Map<String, dynamic>),
  paymentMethod: $enumDecode(_$PaymentMethodEnumMap, json['payment_method']),
  rounding: (json['rounding'] as num).toDouble(),
  member: json['member'] == null
      ? null
      : Member.fromJson(json['member'] as Map<String, dynamic>),
);

Map<String, dynamic> _$RecieptToJson(_Reciept instance) => <String, dynamic>{
  'transaction_id': instance.transactionId,
  'invoice_number': instance.invoiceNumber,
  'total_amount': instance.totalAmount,
  'amount_paid': instance.amountPaid,
  'change': instance.change,
  'typed_discount': instance.typedDiscount,
  'store_name': instance.storeName,
  'transaction_date': instance.transactionDate.toIso8601String(),
  'sub_total': instance.subTotal,
  'line_items': instance.lineItems,
  'return': instance.returnData,
  'payment_method': _$PaymentMethodEnumMap[instance.paymentMethod]!,
  'rounding': instance.rounding,
  'member': instance.member,
};

const _$PaymentMethodEnumMap = {
  PaymentMethod.Cash: 'Cash',
  PaymentMethod.BankTransfer: 'BankTransfer',
  PaymentMethod.Qris: 'Qris',
};
