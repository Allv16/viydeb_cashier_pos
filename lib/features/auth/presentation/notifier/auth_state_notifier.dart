import 'package:viydeb_cashier_pos/features/auth/presentation/notifier/auth_service_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_state_notifier.g.dart';

@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  Future<bool> build() async {
    // Check initial auth state
    return await ref.read(authServiceProvider).isAuthenticated();
  }

  Future<bool> login(String username, String password) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(authServiceProvider).login(username, password);
      state = const AsyncValue.data(true);
      return true;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }

  Future<void> logout() async {
    state = const AsyncValue.loading();
    await ref.read(authServiceProvider).logout();
    state = const AsyncValue.data(false);
  }
}
