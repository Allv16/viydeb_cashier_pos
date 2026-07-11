import 'package:viydeb_cashier_pos/core/utils/dio/dio_provider.dart';
import 'package:viydeb_cashier_pos/env/env.dart';
import 'package:viydeb_cashier_pos/features/auth/data/dto/login_request.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_service_provider.g.dart';

@riverpod
AuthService authService(Ref ref) {
  return AuthService(ref);
}

class AuthService {
  final Ref _ref;
  final _secureStorage = const FlutterSecureStorage();

  AuthService(this._ref);

  Dio get _dio => _ref.read(dioProvider);

  Future<bool> login(String username, String password) async {
    try {
      final uri = Uri(
        scheme: 'https',
        host: Env.apiUrl,
        path: 'api/auth/login',
      );
      final response = await _dio.postUri(
        uri,
        data: LoginRequest(username: username, password: password).toJson(),
      );

      await _secureStorage.write(
        key: 'jwt_token',
        value: response.data['data']['token'],
      );
      return true;
    } on DioException {
      rethrow;
    }
  }

  Future<void> logout() async {
    try {
      await _secureStorage.delete(key: 'jwt_token');
      final uri = Uri(
        scheme: 'https',
        host: Env.apiUrl,
        path: 'api/auth/logout',
      );
      await _dio.postUri(uri);
    } on DioException {
      rethrow;
    }
  }

  Future<bool> isAuthenticated() async {
    final token = await _secureStorage.read(key: 'jwt_token');
    if (token == null) {
      return false;
    }
    if (JwtDecoder.isExpired(token)) {
      await logout();
      return false;
    }
    return true;
  }

  Future<String?> getToken() async {
    return await _secureStorage.read(key: 'jwt_token');
  }

  Future<bool> haveCashierAccess() async {
    final token = await _secureStorage.read(key: 'jwt_token');
    if (token == null) {
      return false;
    }
    final payload = JwtDecoder.decode(token);
    final role =
        payload["http://schemas.microsoft.com/ws/2008/06/identity/claims/role"];
    // Check for role(s)
    if (role == "Kasir" || (role is List && role.contains("Karyawan"))) {
      return true;
    }
    return false;
  }

  Future<String> getUserName() async {
    final token = await _secureStorage.read(key: 'jwt_token');
    if (token == null) {
      return '';
    }
    final payload = JwtDecoder.decode(token);
    return payload["http://schemas.xmlsoap.org/ws/2005/05/identity/claims/name"];
  }
}
