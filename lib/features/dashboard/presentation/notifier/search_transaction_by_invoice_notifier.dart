import 'package:viydeb_cashier_pos/features/cashier/data/repository/transaction_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'search_transaction_by_invoice_notifier.g.dart';

@riverpod
class SearchTransactionByInvoiceNotifier
    extends _$SearchTransactionByInvoiceNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> searchTransactionByInvoice({
    required String invoice,
    required Function(String) onSuccess,
  }) async {
    var transactionRepository = ref.read(transactionRepositoryProvider);
    state = const AsyncLoading();
    var data = await AsyncValue.guard(
      () => transactionRepository.getTransactionByInvoice(invoice: invoice),
    );
    state = data;
    if (state.hasError == false) {
      onSuccess(data.value!.transactions.id);
    }
  }
}
