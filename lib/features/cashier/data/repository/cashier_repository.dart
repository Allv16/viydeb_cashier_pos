import 'dart:async';

import 'package:viydeb_cashier_pos/core/utils/dio/dio_provider.dart';
import 'package:viydeb_cashier_pos/env/env.dart';
import 'package:viydeb_cashier_pos/features/cashier/data/dto/response/product_by_barcode_response.dart';
import 'package:viydeb_cashier_pos/features/cashier/data/dto/response/products_response.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'cashier_repository.g.dart';

class CashierRepository {
  final Dio client;

  const CashierRepository({required this.client});

  Future<ProductsResponse> getProducts({
    required int page,
    required int pageSize,
    CancelToken? cancelToken,
  }) async {
    final uri = Uri(
      scheme: 'https',
      host: Env.apiUrl,
      path: '/api/product',
      queryParameters: {
        'page_number': page.toString(),
        'page_size': pageSize.toString(),
      },
    );
    final response = await client.getUri(uri, cancelToken: cancelToken);

    return ProductsResponse.fromJson(response.data);
  }

  Future<ProductsResponse> searchProducts({
    required int pageSize,
    required String query,
    CancelToken? cancelToken,
  }) async {
    final uri = Uri(
      scheme: 'https',
      host: Env.apiUrl,
      path: '/api/product',
      queryParameters: {'query': query, 'page_size': pageSize.toString()},
    );
    final response = await client.getUri(uri, cancelToken: cancelToken);

    return ProductsResponse.fromJson(response.data);
  }

  Future<ProductByBarcodeResponse> getProductByBarcode({
    required String barcode,
    CancelToken? cancelToken,
  }) async {
    final uri = Uri(
      scheme: 'https',
      host: Env.apiUrl,
      path: '/api/product/variant/barcode/$barcode',
    );
    final response = await client.getUri(uri, cancelToken: cancelToken);

    if (response.statusCode == 404) throw Exception('Product not found');

    return ProductByBarcodeResponse.fromJson(response.data);
  }
}

@riverpod
CashierRepository cashierRepository(Ref ref) {
  return CashierRepository(client: ref.read(dioProvider));
}

@riverpod
Future<ProductsResponse> fetchProducts(
  Ref ref, {
  required int page,
  required int pageSize,
  required String query,
}) async {
  final cashierRepository = ref.watch(cashierRepositoryProvider);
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

  if (query.isEmpty) {
    return cashierRepository.getProducts(
      page: page,
      pageSize: pageSize,
      cancelToken: cancelToken,
    );
  } else {
    return cashierRepository.searchProducts(
      pageSize: pageSize,
      query: query,
      cancelToken: cancelToken,
    );
  }
}
