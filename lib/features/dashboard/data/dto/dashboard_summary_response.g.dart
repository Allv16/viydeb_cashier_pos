// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_summary_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardSummaryResponse _$DashboardSummaryResponseFromJson(
  Map<String, dynamic> json,
) => _DashboardSummaryResponse(
  message: json['message'] as String,
  data: DashboardSummary.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DashboardSummaryResponseToJson(
  _DashboardSummaryResponse instance,
) => <String, dynamic>{'message': instance.message, 'data': instance.data};
