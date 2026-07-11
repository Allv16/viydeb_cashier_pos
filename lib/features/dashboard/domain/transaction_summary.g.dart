// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TransactionSummary _$TransactionSummaryFromJson(Map<String, dynamic> json) =>
    _TransactionSummary(
      totalSales: (json['total_sales'] as num).toDouble(),
      totalDiscount: (json['total_discount'] as num).toDouble(),
      transactionCount: (json['transaction_count'] as num).toInt(),
      itemSold: (json['item_sold'] as num).toInt(),
    );

Map<String, dynamic> _$TransactionSummaryToJson(_TransactionSummary instance) =>
    <String, dynamic>{
      'total_sales': instance.totalSales,
      'total_discount': instance.totalDiscount,
      'transaction_count': instance.transactionCount,
      'item_sold': instance.itemSold,
    };
