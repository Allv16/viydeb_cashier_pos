import 'package:viydeb_cashier_pos/core/routing/app_router.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

part 'dio_provider.g.dart';

@riverpod
Dio dio(Ref ref) {
  final dio = Dio();
  dio.interceptors.add(
    LogInterceptor(
      requestBody: true,
      responseBody: true,
      requestHeader: true,
      responseHeader: true,
    ),
  );
  dio.interceptors.add(_AuthInterceptor(ref));
  return dio;
}

class _AuthInterceptor extends Interceptor {
  final Ref ref;
  final _secureStorage = const FlutterSecureStorage();

  _AuthInterceptor(this.ref);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.path.startsWith("/login")) {
      return handler.next(options);
    }
    final token = await _secureStorage.read(key: 'jwt_token');
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    return handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      GoRouter.of(
        rootNavigatorKey.currentContext!,
      ).go('/login', extra: {'error': true});
      return handler.reject(err);
    }
    return handler.next(err);
  }

  Map<String, String>? parseWwwAuthenticateHeader(String? header) {
    if (header == null) return null;

    final regex = RegExp(r'(\w+)="?([^",]+)"?');
    final matches = regex.allMatches(header);

    return {for (var match in matches) match.group(1)!: match.group(2)!};
  }

  Map<String, String>? parseWwwAuthenticateHeaderr(String? header) {
    if (header == null || header.isEmpty) return null;

    final Map<String, String> result = {};
    // Split by comma, but only those followed by a key=value pair
    final parts = header.split(RegExp(r',\s*(?=\w+=)'));

    for (final part in parts) {
      final match = RegExp(r'(\w+)="([^"]+)"').firstMatch(part.trim());
      if (match != null && match.groupCount == 2) {
        result[match.group(1)!] = match.group(2)!;
      }
    }

    return result.isEmpty ? null : result;
  }
}
