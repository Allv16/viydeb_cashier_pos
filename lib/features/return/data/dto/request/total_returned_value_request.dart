import 'package:viydeb_cashier_pos/features/return/domain/return_line_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'total_returned_value_request.freezed.dart';
part 'total_returned_value_request.g.dart';

@freezed
abstract class TotalReturnedValueRequest with _$TotalReturnedValueRequest {
  @JsonSerializable(explicitToJson: true)
  factory TotalReturnedValueRequest({
    @JsonKey(name: 'returned_line_items')
    required List<ReturnLineItem> returnLineItems,
  }) = _TotalReturnedValueRequest;

  factory TotalReturnedValueRequest.fromJson(Map<String, dynamic> json) =>
      _$TotalReturnedValueRequestFromJson(json);
}
