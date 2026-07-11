import 'package:viydeb_cashier_pos/core/utils/dio/dio_provider.dart';
import 'package:viydeb_cashier_pos/env/env.dart';
import 'package:viydeb_cashier_pos/features/auth/data/dto/store_response.dart';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

part 'store_repository.g.dart';

class StoreRepository {
  final Dio client;

  const StoreRepository({required this.client});

  Future<StoreResponse> fetchStores({CancelToken? cancelToken}) async {
    final uri = Uri(
      scheme: 'https',
      host: Env.apiUrl,
      path: 'api/store',
      queryParameters: {"excludeWarehouse": "true"},
    );
    final response = await client.getUri(uri, cancelToken: cancelToken);
    return StoreResponse.fromJson(response.data);
  }
}

@riverpod
StoreRepository storeRepository(Ref ref) {
  return StoreRepository(client: ref.read(dioProvider));
}
