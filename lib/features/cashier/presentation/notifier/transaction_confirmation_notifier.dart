import 'package:viydeb_cashier_pos/features/cashier/data/dto/request/transaction_requests.dart';
import 'package:viydeb_cashier_pos/features/cashier/data/dto/response/transaction_confirmation_response.dart';
import 'package:viydeb_cashier_pos/features/cashier/data/repository/transaction_repository.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/notifier/product_line_notifier.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/notifier/transaction_member_notifier.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/notifier/transaction_shop_discount_amount_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'transaction_confirmation_notifier.g.dart';

@riverpod
class TransactionConfirmationNotifier
    extends _$TransactionConfirmationNotifier {
  @override
  FutureOr<void> build() {}

  Future<TransactionConfirmationResponse> getTransactionConfrimation() async {
    final transactionRepository = ref.read(transactionRepositoryProvider);
    final member = ref.read(transactionMemberNotifierProvider);
    final productLines = ref
        .watch(productLinesNotifierProvider)
        .map((e) => ProductLineRequest.fromProductLine(e))
        .toList();
    final shopDiscount = ref.watch(transactionShopDiscountAmountProvider);
    state = const AsyncLoading();
    var response = await AsyncValue.guard(
      () => transactionRepository.getTransactionConfirmation(
        productLines: productLines,
        typedDiscount: shopDiscount,
        memberId: member?.id,
      ),
    );
    state = response;

    return response.value!;
  }
}
