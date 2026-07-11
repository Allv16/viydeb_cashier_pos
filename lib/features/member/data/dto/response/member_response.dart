import 'package:viydeb_cashier_pos/features/member/domain/member.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'member_response.freezed.dart';
part 'member_response.g.dart';

@freezed
abstract class MemberResponse with _$MemberResponse {
  factory MemberResponse({
    required String message,
    @JsonKey(name: 'data') List<Member>? members,
  }) = _MemberResponse;

  factory MemberResponse.fromJson(Map<String, dynamic> json) =>
      _$MemberResponseFromJson(json);
}
