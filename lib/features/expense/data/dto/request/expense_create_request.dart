import 'package:freezed_annotation/freezed_annotation.dart';

part 'expense_create_request.freezed.dart';
part 'expense_create_request.g.dart';

@freezed
abstract class ExpenseCreateRequest with _$ExpenseCreateRequest {
  @JsonSerializable(explicitToJson: true)
  factory ExpenseCreateRequest({
    required String date,
    required String reason,
    required double amount,
    @JsonKey(name: "store_id") required String storeId,
  }) = _ExpenseCreateRequest;

  factory ExpenseCreateRequest.fromJson(Map<String, dynamic> json) =>
      _$ExpenseCreateRequestFromJson(json);
}
