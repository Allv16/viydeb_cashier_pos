import 'package:freezed_annotation/freezed_annotation.dart';

part 'created_by_user.freezed.dart';
part 'created_by_user.g.dart';

@freezed
abstract class CreatedByUser with _$CreatedByUser {
  factory CreatedByUser({
    required String id,
    required String username,
  }) = _CreatedByUser;

  factory CreatedByUser.fromJson(Map<String, dynamic> json) =>
      _$CreatedByUserFromJson(json);
}
