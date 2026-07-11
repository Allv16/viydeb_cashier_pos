// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReturnSummary _$ReturnSummaryFromJson(Map<String, dynamic> json) =>
    _ReturnSummary(
      totalUnderpaid: (json['total_underpaid'] as num).toDouble(),
      totalDiscount: (json['total_discount'] as num).toDouble(),
      returnCount: (json['return_count'] as num).toInt(),
    );

Map<String, dynamic> _$ReturnSummaryToJson(_ReturnSummary instance) =>
    <String, dynamic>{
      'total_underpaid': instance.totalUnderpaid,
      'total_discount': instance.totalDiscount,
      'return_count': instance.returnCount,
    };
