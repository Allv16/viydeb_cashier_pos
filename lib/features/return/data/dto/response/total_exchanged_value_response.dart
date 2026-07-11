import 'package:viydeb_cashier_pos/features/return/domain/total_value_exchange_line_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'total_exchanged_value_response.freezed.dart';
part 'total_exchanged_value_response.g.dart';

@freezed
abstract class TotalExchangedValueResponse with _$TotalExchangedValueResponse {
  @JsonSerializable(explicitToJson: true)
  factory TotalExchangedValueResponse({
    required String message,
    @JsonKey(name: 'data')
    required TotalValueExchangeLineItem totalReturnedValue,
  }) = _TotalExchangedValueResponse;

  factory TotalExchangedValueResponse.fromJson(Map<String, dynamic> json) =>
      _$TotalExchangedValueResponseFromJson(json);
}
