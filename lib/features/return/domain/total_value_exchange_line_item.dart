import 'package:freezed_annotation/freezed_annotation.dart';

part 'total_value_exchange_line_item.freezed.dart';
part 'total_value_exchange_line_item.g.dart';

@freezed
abstract class TotalValueExchangeLineItem with _$TotalValueExchangeLineItem {
  @JsonSerializable(explicitToJson: true)
  factory TotalValueExchangeLineItem({
    @JsonKey(name: "total_exchange_value") required double totalExchangeValue,
  }) = _TotalValueExchangeLineItem;

  factory TotalValueExchangeLineItem.fromJson(Map<String, dynamic> json) =>
      _$TotalValueExchangeLineItemFromJson(json);
}
