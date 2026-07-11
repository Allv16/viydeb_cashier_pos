import 'package:freezed_annotation/freezed_annotation.dart';

part 'total_value_return_line_items.freezed.dart';
part 'total_value_return_line_items.g.dart';

@freezed
abstract class TotalValueReturnLineItems with _$TotalValueReturnLineItems {
  @JsonSerializable(explicitToJson: true)
  factory TotalValueReturnLineItems({
    @JsonKey(name: "total_returned_value") required double totalReturnedValue,
  }) = _TotalValueReturnLineItems;

  factory TotalValueReturnLineItems.fromJson(Map<String, dynamic> json) =>
      _$TotalValueReturnLineItemsFromJson(json);
}
