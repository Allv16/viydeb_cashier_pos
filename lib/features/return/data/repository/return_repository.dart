import 'package:viydeb_cashier_pos/core/utils/dio/dio_provider.dart';
import 'package:viydeb_cashier_pos/env/env.dart';
import 'package:viydeb_cashier_pos/features/auth/data/repository/saved_store_repository.dart';
import 'package:viydeb_cashier_pos/features/cashier/data/dto/request/transaction_requests.dart';
import 'package:viydeb_cashier_pos/features/return/data/dto/request/create_return_request.dart';
import 'package:viydeb_cashier_pos/features/return/data/dto/request/return_confirmation_request.dart';
import 'package:viydeb_cashier_pos/features/return/data/dto/request/total_exchange_value_request.dart';
import 'package:viydeb_cashier_pos/features/return/data/dto/request/total_returned_value_request.dart';
import 'package:viydeb_cashier_pos/features/return/data/dto/response/create_return_response.dart';
import 'package:viydeb_cashier_pos/features/return/data/dto/response/return_confirmation_response.dart';
import 'package:viydeb_cashier_pos/features/return/data/dto/response/total_exchanged_value_response.dart';
import 'package:viydeb_cashier_pos/features/return/data/dto/response/total_returned_value_response.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return_line_item.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'return_repository.g.dart';

class ReturnRepository {
  final Dio client;
  final SavedStoreRepository savedStoreRepository;

  const ReturnRepository(this.savedStoreRepository, {required this.client});

  Future<TotalReturnedValueResponse> getTotalReturnedValue(
    List<ReturnLineItem> returnLineItems, {
    CancelToken? cancelToken,
  }) async {
    final uri = Uri(
      scheme: 'https',
      host: Env.apiUrl,
      path: 'api/return/total-returned-value',
    );
    final response = await client.postUri(
      uri,
      cancelToken: cancelToken,
      data: TotalReturnedValueRequest(
        returnLineItems: returnLineItems,
      ).toJson(),
    );
    return TotalReturnedValueResponse.fromJson(response.data);
  }

  Future<TotalExchangedValueResponse> getTotalExchangeValue(
    List<ProductLineRequest> exchangeLineRequest, {
    CancelToken? cancelToken,
  }) async {
    final uri = Uri(
      scheme: 'https',
      host: Env.apiUrl,
      path: 'api/return/total-exchange-value',
    );
    final response = await client.postUri(
      uri,
      cancelToken: cancelToken,
      data: TotalExchangeValueRequest(
        productLine: exchangeLineRequest,
      ).toJson(),
    );
    return TotalExchangedValueResponse.fromJson(response.data);
  }

  Future<ReturnConfirmationResponse> getReturnConfirmation(
    String transactionId,
    double shopDiscount,
    List<ReturnLineItem> returnLineItems,
    List<ProductLineRequest> exchangeItems, {
    CancelToken? cancelToken,
  }) async {
    final uri = Uri(
      scheme: 'https',
      host: Env.apiUrl,
      path: 'api/return/confirmation',
    );
    final data = ReturnConfirmationRequest(
      transactionId: transactionId,
      returnLineItems: returnLineItems,
      exchangeItems: exchangeItems,
      shopDiscount: shopDiscount,
      storeId: await savedStoreRepository.getSavedStoreId(),
    ).toJson();
    final response = await client.postUri(
      uri,
      cancelToken: cancelToken,
      data: data,
    );
    return ReturnConfirmationResponse.fromJson(response.data);
  }

  Future<CreateReturnResponse> createReturn(
    String transactionId,
    double amountPaid,
    double shopDiscount,
    List<ReturnLineItem> returnLineItems,
    List<ProductLineRequest> exchangeItems,
    PaymentMethod paymentMethod, {
    CancelToken? cancelToken,
  }) async {
    final uri = Uri(
      scheme: 'https',
      host: Env.apiUrl,
      path: 'api/return/create',
    );
    final data = CreateReturnRequest(
      amountPaid: amountPaid,
      exchangeItems: exchangeItems,
      returnLineItems: returnLineItems,
      paymentMethod: paymentMethod,
      shopDiscount: shopDiscount,
      transactionId: transactionId,
      storeId: await savedStoreRepository.getSavedStoreId(),
    ).toJson();
    final response = await client.postUri(
      uri,
      cancelToken: cancelToken,
      data: data,
    );
    return CreateReturnResponse.fromJson(response.data);
  }
}

@riverpod
ReturnRepository returnRepository(Ref ref) {
  return ReturnRepository(
    ref.watch(savedStoreRepositoryProvider),
    client: ref.read(dioProvider),
  );
}
