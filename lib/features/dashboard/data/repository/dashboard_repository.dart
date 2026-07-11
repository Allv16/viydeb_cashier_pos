import 'dart:async';

import 'package:viydeb_cashier_pos/core/utils/date_utils.dart';
import 'package:viydeb_cashier_pos/core/utils/dio/dio_provider.dart';
import 'package:viydeb_cashier_pos/env/env.dart';
import 'package:viydeb_cashier_pos/features/auth/data/repository/saved_store_repository.dart';
import 'package:viydeb_cashier_pos/features/dashboard/data/dto/dashboard_summary_response.dart';
import 'package:viydeb_cashier_pos/features/dashboard/data/dto/last_transaction_response.dart';
import 'package:viydeb_cashier_pos/features/dashboard/data/dto/return_response.dart';
import 'package:viydeb_cashier_pos/features/dashboard/data/dto/transaction_response.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dashboard_repository.g.dart';

class DashboardRepository {
  final Dio client;
  final SavedStoreRepository savedStoreRepository;

  const DashboardRepository(this.savedStoreRepository, {required this.client});

  Future<DashboardSummaryResponse> getDashboardSummary({
    CancelToken? cancelToken,
  }) async {
    final todayDate = parseDateTimeToDateOnly(DateTime.now());
    final uri = Uri(
      scheme: 'https',
      host: Env.apiUrl,
      path: '/api/dashboard/mobile-summary',
      queryParameters: {
        'start_date': todayDate,
        'end_date': todayDate,
        'store_id': await savedStoreRepository.getSavedStoreId(),
      },
    );
    final response = await client.getUri(uri, cancelToken: cancelToken);
    return DashboardSummaryResponse.fromJson(response.data);
  }

  Future<LastTransactionResponse> getLastTransaction({
    CancelToken? cancelToken,
  }) async {
    final uri = Uri(
      scheme: 'https',
      host: Env.apiUrl,
      path: '/api/dashboard/last-transaction',
      queryParameters: {
        'storeId': await savedStoreRepository.getSavedStoreId(),
      },
    );

    final response = await client.getUri(uri, cancelToken: cancelToken);
    return LastTransactionResponse.fromJson(response.data);
  }

  Future<TransactionResponse> getTransaction({
    required int page,
    required int pageSize,
    CancelToken? cancelToken,
  }) async {
    final todayDate = parseDateTimeToDateOnly(DateTime.now());
    final uri = Uri(
      scheme: 'https',
      host: Env.apiUrl,
      path: '/api/transaction',
      queryParameters: {
        'page_number': page.toString(),
        'page_size': pageSize.toString(),
        'store_id': await savedStoreRepository.getSavedStoreId(),
        'start_date': todayDate,
        'end_date': todayDate,
      },
    );
    final response = await client.getUri(uri, cancelToken: cancelToken);

    return TransactionResponse.fromJsonWithHeader(
      response.data,
      response.headers.map,
    );
  }

  Future<ReturnResponse> getReturn({
    required int page,
    required int pageSize,
    CancelToken? cancelToken,
  }) async {
    final todayDate = parseDateTimeToDateOnly(DateTime.now());
    final uri = Uri(
      scheme: 'https',
      host: Env.apiUrl,
      path: '/api/return',
      queryParameters: {
        'page_number': page.toString(),
        'page_size': pageSize.toString(),
        'store_id': await savedStoreRepository.getSavedStoreId(),
        'start_date': todayDate,
        'end_date': todayDate,
      },
    );
    final response = await client.getUri(uri, cancelToken: cancelToken);
    return ReturnResponse.fromJson(response.data);
  }
}

@riverpod
DashboardRepository dashboardRepository(Ref ref) {
  return DashboardRepository(
    ref.watch(savedStoreRepositoryProvider),
    client: ref.read(dioProvider),
  );
}

@riverpod
Future<DashboardSummaryResponse> fetchDashboardSummary(Ref ref) async {
  final dashboardRepository = ref.watch(dashboardRepositoryProvider);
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

  return await dashboardRepository.getDashboardSummary(
    cancelToken: cancelToken,
  );
}

@riverpod
Future<LastTransactionResponse> fetchLastTransaction(Ref ref) async {
  final dashboardRepository = ref.watch(dashboardRepositoryProvider);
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

  return await dashboardRepository.getLastTransaction(cancelToken: cancelToken);
}

@riverpod
Future<TransactionResponse> fetchTransaction(
  Ref ref, {
  required int page,
  required int pageSize,
}) async {
  final dashboardRepository = ref.watch(dashboardRepositoryProvider);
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

  return await dashboardRepository.getTransaction(
    page: page,
    pageSize: pageSize,
    cancelToken: cancelToken,
  );
}

@riverpod
Future<ReturnResponse> fetchReturn(
  Ref ref, {
  required int page,
  required int pageSize,
}) async {
  final dashboardRepository = ref.watch(dashboardRepositoryProvider);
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

  return await dashboardRepository.getReturn(
    page: page,
    pageSize: pageSize,
    cancelToken: cancelToken,
  );
}
