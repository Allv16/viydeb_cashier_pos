import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:viydeb_cashier_pos/core/utils/dio/dio_provider.dart';
import 'package:viydeb_cashier_pos/env/env.dart';
import 'package:viydeb_cashier_pos/features/auth/data/repository/saved_store_repository.dart';
import 'package:viydeb_cashier_pos/features/cashier/data/dto/request/transaction_requests.dart';
import 'package:viydeb_cashier_pos/features/cashier/data/dto/response/reciept_response.dart';
import 'package:viydeb_cashier_pos/features/cashier/data/dto/response/transaction_confirmation_response.dart';
import 'package:viydeb_cashier_pos/features/dashboard/data/dto/get_transaction_by_invoice_response.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'transaction_repository.g.dart';

class TransactionRepository {
  final Dio client;
  final SavedStoreRepository savedStoreRepository;

  const TransactionRepository(
    this.savedStoreRepository, {
    required this.client,
  });

  Future<TransactionConfirmationResponse> getTransactionConfirmation({
    required double typedDiscount,
    required List<ProductLineRequest> productLines,
    String? memberId,
  }) async {
    final uri = Uri(
      scheme: 'https',
      host: Env.apiUrl,
      path: '/api/transaction/confirmation',
    );

    final data = TransactionConfirmationRequest(
      typedDiscount: typedDiscount,
      products: productLines,
      memberId: memberId,
    );

    final response = await client.postUri(uri, data: data.toJson());

    if (response.statusCode != 200) {
      throw Exception('Failed to get transaction confirmation');
    }

    return TransactionConfirmationResponse.fromJson(response.data);
  }

  Future<RecieptResponse> createTransaction({
    required double typedDiscount,
    required List<ProductLineRequest> productLines,
    required double amountPaid,
    required PaymentMethod paymentMethod,
    String? memberId,
  }) async {
    final uri = Uri(
      scheme: 'https',
      host: Env.apiUrl,
      path: '/api/transaction',
    );

    final data = TransactionCreateRequest(
      products: productLines,
      paymentMethod: paymentMethod,
      typedDiscount: typedDiscount,
      amountPaid: amountPaid,
      storeId: await savedStoreRepository.getSavedStoreId(),
      memberId: memberId,
    );

    final response = await client.postUri(uri, data: data.toJson());

    return RecieptResponse.fromJson(response.data);
  }

  Future<RecieptResponse> getTransactionById({
    required String transactionId,
  }) async {
    final uri = Uri(
      scheme: 'https',
      host: Env.apiUrl,
      path: '/api/transaction/$transactionId',
    );

    final response = await client.get(uri.toString());

    return RecieptResponse.fromJson(response.data);
  }

  Future<GetTransactionByInvoiceResponse> getTransactionByInvoice({
    required String invoice,
  }) async {
    final uri = Uri(
      scheme: 'https',
      host: Env.apiUrl,
      path: '/api/transaction/invoice/$invoice',
    );

    final response = await client.getUri(uri);

    if (response.statusCode == 404) {
      throw DioException(
        requestOptions: RequestOptions(path: uri.toString()),
        response: response,
      );
    }

    return GetTransactionByInvoiceResponse.fromJson(response.data);
  }
}

@riverpod
TransactionRepository transactionRepository(Ref ref) {
  return TransactionRepository(
    client: ref.read(dioProvider),
    ref.watch(savedStoreRepositoryProvider),
  );
}

@riverpod
Future<RecieptResponse> getTransactionById(
  Ref ref, {
  required String transactionId,
}) async {
  final transactionRepository = ref.watch(transactionRepositoryProvider);

  return transactionRepository.getTransactionById(transactionId: transactionId);
}
