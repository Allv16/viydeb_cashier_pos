import 'package:viydeb_cashier_pos/features/cashier/domain/reciept.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'reciept_response.freezed.dart';
part 'reciept_response.g.dart';

@freezed
abstract class RecieptResponse with _$RecieptResponse {
  factory RecieptResponse({
    required String message,
    @JsonKey(name: 'data') required Reciept reciept,
  }) = _ReciptResponse;

  factory RecieptResponse.fromJson(Map<String, dynamic> json) =>
      _$RecieptResponseFromJson(json);
}
