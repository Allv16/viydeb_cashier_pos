import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:viydeb_cashier_pos/core/utils/date_utils.dart';
import 'package:viydeb_cashier_pos/core/utils/dio/dio_provider.dart';
import 'package:viydeb_cashier_pos/env/env.dart';
import 'package:viydeb_cashier_pos/features/auth/data/repository/saved_store_repository.dart';
import 'package:viydeb_cashier_pos/features/expense/data/dto/request/expense_create_request.dart';
import 'package:viydeb_cashier_pos/features/expense/data/dto/response/expense_response.dart';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'expense_repository.g.dart';

class ExpenseRepository {
  final Dio client;
  final SavedStoreRepository savedStoreRepository;

  const ExpenseRepository(this.savedStoreRepository, {required this.client});

  Future<ExpenseResponse> getExpenses({CancelToken? cancelToken}) async {
    final uri = Uri(
      scheme: 'https',
      host: Env.apiUrl,
      path: '/api/expense/today',
      queryParameters: {
        'storeId': await savedStoreRepository.getSavedStoreId(),
      },
    );
    final response = await client.getUri(uri, cancelToken: cancelToken);
    return ExpenseResponse.fromJson(response.data);
  }

  Future<void> createExpense({
    required String reason,
    required double amount,
  }) async {
    final uri = Uri(scheme: 'https', host: Env.apiUrl, path: '/api/expense');
    final request = ExpenseCreateRequest(
      date: parseDateTimeToDateOnly(DateTime.now()),
      reason: reason,
      amount: amount,
      storeId: await savedStoreRepository.getSavedStoreId(),
    );
    await client.postUri(uri, data: request.toJson());
  }
}

@riverpod
ExpenseRepository expenseRepository(Ref ref) {
  return ExpenseRepository(
    ref.watch(savedStoreRepositoryProvider),
    client: ref.read(dioProvider),
  );
}

@riverpod
Future<ExpenseResponse> fetchExpenses(Ref ref) async {
  final expenseRepository = ref.watch(expenseRepositoryProvider);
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

  return expenseRepository.getExpenses(cancelToken: cancelToken);
}
