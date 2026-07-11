import 'package:viydeb_cashier_pos/features/return/domain/total_value_return_line_items.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'total_returned_value_response.freezed.dart';
part 'total_returned_value_response.g.dart';

@freezed
abstract class TotalReturnedValueResponse with _$TotalReturnedValueResponse {
  @JsonSerializable(explicitToJson: true)
  factory TotalReturnedValueResponse({
    required String message,
    @JsonKey(name: 'data')
    required TotalValueReturnLineItems totalReturnedValue,
  }) = _TotalReturnedValueResponse;

  factory TotalReturnedValueResponse.fromJson(Map<String, dynamic> json) =>
      _$TotalReturnedValueResponseFromJson(json);
}
