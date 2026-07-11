import 'package:viydeb_cashier_pos/features/return/domain/return_confirmation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'return_confirmation_response.freezed.dart';
part 'return_confirmation_response.g.dart';

@freezed
abstract class ReturnConfirmationResponse with _$ReturnConfirmationResponse {
  @JsonSerializable(explicitToJson: true)
  const factory ReturnConfirmationResponse({
    @Default('') String message,
    @JsonKey(name: 'data') required ReturnConfirmation returnConfirmation,
  }) = _ReturnConfirmationResponse;

  factory ReturnConfirmationResponse.fromJson(Map<String, dynamic> json) =>
      _$ReturnConfirmationResponseFromJson(json);
}
