import 'package:viydeb_cashier_pos/features/auth/presentation/notifier/auth_service_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'username_state_notifier.g.dart';

@riverpod
class UsernameStateNotifier extends _$UsernameStateNotifier {
  @override
  Future<String> build() async {
    return await ref.read(authServiceProvider).getUserName();
  }
}
