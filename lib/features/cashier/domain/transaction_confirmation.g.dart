// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_confirmation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TransactionConfirmation _$TransactionConfirmationFromJson(
  Map<String, dynamic> json,
) => _TransactionConfirmation(
  typedDiscount: (json['typed_discount'] as num).toDouble(),
  rounding: (json['rounding'] as num).toDouble(),
  totalAmount: (json['total_amount'] as num).toDouble(),
  totalPrice: (json['total_price'] as num).toDouble(),
  lineItems: (json['line_items'] as List<dynamic>)
      .map((e) => ProductLine.fromJson(e as Map<String, dynamic>))
      .toList(),
  member: json['member'] == null
      ? null
      : Member.fromJson(json['member'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TransactionConfirmationToJson(
  _TransactionConfirmation instance,
) => <String, dynamic>{
  'typed_discount': instance.typedDiscount,
  'rounding': instance.rounding,
  'total_amount': instance.totalAmount,
  'total_price': instance.totalPrice,
  'line_items': instance.lineItems,
  'member': instance.member,
};
