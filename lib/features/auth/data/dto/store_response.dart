import 'package:viydeb_cashier_pos/features/auth/data/dto/store.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'store_response.freezed.dart';
part 'store_response.g.dart';

@freezed
abstract class StoreResponse with _$StoreResponse {
  factory StoreResponse({
    required String message,
    @JsonKey(name: 'data') List<Store>? stores,
  }) = _StoreResponse;

  factory StoreResponse.fromJson(Map<String, dynamic> json) =>
      _$StoreResponseFromJson(json);
}
