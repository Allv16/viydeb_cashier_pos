import 'package:viydeb_cashier_pos/features/cashier/data/dto/request/transaction_requests.dart';
import 'package:viydeb_cashier_pos/features/cashier/data/dto/response/reciept_response.dart';
import 'package:viydeb_cashier_pos/features/cashier/data/repository/transaction_repository.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/notifier/product_line_notifier.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/notifier/transaction_member_notifier.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/notifier/transaction_shop_discount_amount_notifier.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'transaction_create_notifier.g.dart';

@riverpod
class TransactionCreateNotifier extends _$TransactionCreateNotifier {
  @override
  FutureOr<void> build() {}

  Future<RecieptResponse> createTransaction({
    required double amountPaid,
    required PaymentMethod paymentMethod,
  }) async {
    final transactionRepository = ref.read(transactionRepositoryProvider);
    final productLines = ref
        .watch(productLinesNotifierProvider)
        .map((e) => ProductLineRequest.fromProductLine(e))
        .toList();
    final double shopDiscount = ref.watch(
      transactionShopDiscountAmountProvider,
    );
    state = const AsyncLoading();
    final member = ref.read(transactionMemberNotifierProvider);
    var response = await AsyncValue.guard(
      () => transactionRepository.createTransaction(
        typedDiscount: shopDiscount,
        productLines: productLines,
        amountPaid: amountPaid,
        paymentMethod: paymentMethod,
        memberId: member?.id,
      ),
    );
    state = response;
    return response.value!;
  }
}
