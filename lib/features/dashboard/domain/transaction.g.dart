// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Transaction _$TransactionFromJson(Map<String, dynamic> json) => _Transaction(
  id: json['id'] as String,
  transactionDate: parseDateTimeFromJson(json['transaction_date'] as String),
  invoiceNumber: json['invoice_number'] as String,
  totalAmount: (json['total_amount'] as num).toDouble(),
  amountPaid: (json['amount_paid'] as num).toDouble(),
  typedDiscount: (json['typed_discount'] as num).toDouble(),
  itemCount: (json['item_count'] as num).toInt(),
  paymentMethod: $enumDecode(_$PaymentMethodEnumMap, json['payment_method']),
);

Map<String, dynamic> _$TransactionToJson(_Transaction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'transaction_date': instance.transactionDate.toIso8601String(),
      'invoice_number': instance.invoiceNumber,
      'total_amount': instance.totalAmount,
      'amount_paid': instance.amountPaid,
      'typed_discount': instance.typedDiscount,
      'item_count': instance.itemCount,
      'payment_method': _$PaymentMethodEnumMap[instance.paymentMethod]!,
    };

const _$PaymentMethodEnumMap = {
  PaymentMethod.Cash: 'Cash',
  PaymentMethod.BankTransfer: 'BankTransfer',
  PaymentMethod.Qris: 'Qris',
};
