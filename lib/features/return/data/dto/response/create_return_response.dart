import 'package:viydeb_cashier_pos/features/return/domain/return.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_return_response.freezed.dart';
part 'create_return_response.g.dart';

@freezed
abstract class CreateReturnResponse with _$CreateReturnResponse {
  @JsonSerializable(explicitToJson: true)
  const factory CreateReturnResponse({
    @Default('') String message,
    @JsonKey(name: 'data') required Return returnObj,
  }) = _CreateReturnResponse;

  factory CreateReturnResponse.fromJson(Map<String, dynamic> json) =>
      _$CreateReturnResponseFromJson(json);
}
