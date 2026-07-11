import 'package:viydeb_cashier_pos/features/return/domain/return.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'return_response.freezed.dart';
part 'return_response.g.dart';

@freezed
abstract class ReturnResponse with _$ReturnResponse {
  factory ReturnResponse({
    required String message,
    @JsonKey(name: 'data') required List<Return> returns,
  }) = _ReturnResponse;

  factory ReturnResponse.fromJson(Map<String, dynamic> json) =>
      _$ReturnResponseFromJson(json);
}
