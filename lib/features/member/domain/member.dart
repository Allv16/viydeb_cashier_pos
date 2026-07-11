import 'package:viydeb_cashier_pos/features/auth/data/dto/created_by_user.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'member.freezed.dart';
part 'member.g.dart';

@freezed
abstract class Member with _$Member {
  factory Member({
    required String id,
    required String name,
    required String address,
    required String phone,
    @JsonKey(name: "created_by") CreatedByUser? createdBy,
    @JsonKey(name: "created_at") required String createdAt,
    @JsonKey(name: "birth_date") required String birthDate,
  }) = _Member;

  factory Member.fromJson(Map<String, dynamic> json) => _$MemberFromJson(json);
}
