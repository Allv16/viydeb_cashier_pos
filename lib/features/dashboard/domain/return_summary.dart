import 'package:freezed_annotation/freezed_annotation.dart';

part 'return_summary.freezed.dart';
part 'return_summary.g.dart';

@freezed
abstract class ReturnSummary with _$ReturnSummary {
  factory ReturnSummary({
    @JsonKey(name: "total_underpaid") required double totalUnderpaid,
    @JsonKey(name: "total_discount") required double totalDiscount,
    @JsonKey(name: "return_count") required int returnCount,
  }) = _ReturnSummary;

  factory ReturnSummary.fromJson(Map<String, dynamic> json) =>
      _$ReturnSummaryFromJson(json);
}
