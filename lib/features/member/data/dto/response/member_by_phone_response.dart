import 'package:viydeb_cashier_pos/features/member/domain/member.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'member_by_phone_response.freezed.dart';
part 'member_by_phone_response.g.dart';

@freezed
abstract class MemberByPhoneResponse with _$MemberByPhoneResponse {
  factory MemberByPhoneResponse({
    required String message,
    @JsonKey(name: 'data') Member? member,
  }) = _MemberByPhoneResponse;

  factory MemberByPhoneResponse.fromJson(Map<String, dynamic> json) =>
      _$MemberByPhoneResponseFromJson(json);
}
