import 'package:freezed_annotation/freezed_annotation.dart';

part 'member_create_request.freezed.dart';
part 'member_create_request.g.dart';

@freezed
abstract class MemberCreateRequest with _$MemberCreateRequest {
  @JsonSerializable(explicitToJson: true)
  factory MemberCreateRequest({
    required String name,
    required String address,
    required String phone,
    @JsonKey(name: "birth_date") required String birthDate,
  }) = _MemberCreateRequest;

  factory MemberCreateRequest.fromJson(Map<String, dynamic> json) =>
      _$MemberCreateRequestFromJson(json);
}
