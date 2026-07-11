import 'package:viydeb_cashier_pos/features/dashboard/domain/dashboard_summary.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_summary_response.freezed.dart';
part 'dashboard_summary_response.g.dart';

@freezed
abstract class DashboardSummaryResponse with _$DashboardSummaryResponse {
  factory DashboardSummaryResponse({
    required String message,
    @JsonKey(name: "data") required DashboardSummary data,
  }) = _DashboardSummaryResponse;

  factory DashboardSummaryResponse.fromJson(Map<String, dynamic> json) =>
      _$DashboardSummaryResponseFromJson(json);
}
