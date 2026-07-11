import 'package:viydeb_cashier_pos/features/member/domain/member.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'transaction_member_notifier.g.dart';

@riverpod
class TransactionMemberNotifier extends _$TransactionMemberNotifier {
  @override
  Member? build() {
    return null;
  }

  void setMember(Member member) {
    state = member;
  }

  void clearMember() {
    state = null;
  }
}
