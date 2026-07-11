import 'package:viydeb_cashier_pos/features/cashier/data/dto/request/transaction_requests.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'total_exchange_value_request.freezed.dart';
part 'total_exchange_value_request.g.dart';

@freezed
abstract class TotalExchangeValueRequest with _$TotalExchangeValueRequest {
  @JsonSerializable(explicitToJson: true)
  factory TotalExchangeValueRequest({
    @JsonKey(name: 'products') required List<ProductLineRequest> productLine,
  }) = _TotalExchangeValueRequest;

  factory TotalExchangeValueRequest.fromJson(Map<String, dynamic> json) =>
      _$TotalExchangeValueRequestFromJson(json);
}
