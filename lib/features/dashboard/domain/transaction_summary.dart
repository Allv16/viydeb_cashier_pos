import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_summary.freezed.dart';
part 'transaction_summary.g.dart';

@freezed
abstract class TransactionSummary with _$TransactionSummary {
  factory TransactionSummary({
    @JsonKey(name: "total_sales") required double totalSales,
    @JsonKey(name: "total_discount") required double totalDiscount,
    @JsonKey(name: "transaction_count") required int transactionCount,
    @JsonKey(name: "item_sold") required int itemSold,
  }) = _TransactionSummary;

  factory TransactionSummary.fromJson(Map<String, dynamic> json) =>
      _$TransactionSummaryFromJson(json);
}
