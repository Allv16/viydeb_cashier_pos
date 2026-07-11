import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:viydeb_cashier_pos/core/utils/date_utils.dart';
import 'package:viydeb_cashier_pos/core/utils/dio/dio_provider.dart';
import 'package:viydeb_cashier_pos/env/env.dart';
import 'package:viydeb_cashier_pos/features/member/data/dto/request/member_create_request.dart';
import 'package:viydeb_cashier_pos/features/member/data/dto/response/member_by_phone_response.dart';
import 'package:viydeb_cashier_pos/features/member/data/dto/response/member_response.dart';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'member_repository.g.dart';

class MemberRepository {
  final Dio client;

  const MemberRepository({required this.client});

  Future<void> createMember({
    required String name,
    required String address,
    required String phone,
    required DateTime birthDate,
  }) async {
    final uri = Uri(scheme: 'https', host: Env.apiUrl, path: '/api/member');
    final request = MemberCreateRequest(
      name: name,
      address: address,
      phone: phone,
      birthDate: parseDateTimeToDateOnly(birthDate),
    );
    await client.postUri(uri, data: request.toJson());
  }

  Future<MemberResponse> getMembers({
    required int page,
    required int pageSize,
    CancelToken? cancelToken,
  }) async {
    final uri = Uri(
      scheme: 'https',
      host: Env.apiUrl,
      path: '/api/member',
      queryParameters: {
        'page_number': page.toString(),
        'page_size': pageSize.toString(),
      },
    );
    final response = await client.getUri(uri, cancelToken: cancelToken);
    return MemberResponse.fromJson(response.data);
  }

  Future<MemberByPhoneResponse?> getMemberByPhone({
    required String phone,
    CancelToken? cancelToken,
  }) async {
    final uri = Uri(
      scheme: 'https',
      host: Env.apiUrl,
      path: '/api/member/phone/$phone',
    );

    try {
      final response = await client.getUri(uri, cancelToken: cancelToken);
      return MemberByPhoneResponse.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 400) {
        return null;
      }
      rethrow; // or handle other errors as needed
    }
  }
}

@riverpod
MemberRepository memberRepository(Ref ref) {
  return MemberRepository(client: ref.read(dioProvider));
}

@riverpod
Future<MemberResponse> fetchMembers(
  Ref ref, {
  required int page,
  required int pageSize,
}) async {
  final repository = ref.watch(memberRepositoryProvider);
  final cancelToken = CancelToken();
  final link = ref.keepAlive();
  Timer? timer;

  ref.onDispose(() {
    cancelToken.cancel();
    timer?.cancel();
  });

  ref.onCancel(() {
    timer = Timer(const Duration(seconds: 30), () {
      link.close();
    });
  });

  ref.onResume(() {
    timer?.cancel();
  });

  return repository.getMembers(
    page: page,
    pageSize: pageSize,
    cancelToken: cancelToken,
  );
}
