import 'dart:async';

import 'package:viydeb_cashier_pos/features/cashier/data/dto/request/transaction_requests.dart';
import 'package:viydeb_cashier_pos/features/return/data/repository/return_repository.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/notifier/exchange_product_line_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'total_exchange_line_items_notifier.g.dart';

@riverpod
class TotalExchangeLineItemsNotifier extends _$TotalExchangeLineItemsNotifier {
  Timer? _debouncerTimer;

  @override
  double build() {
    ref.onDispose(() {
      _debouncerTimer?.cancel();
    });
    return 0;
  }

  void updateTotalValueExchangeLineItems() async {
    final exchangeLineItems = ref.read(exchangeProductLineNotifierProvider);
    final returnRepository = ref.watch(returnRepositoryProvider);
    if (_debouncerTimer != null) _debouncerTimer!.cancel();
    _debouncerTimer = Timer(const Duration(milliseconds: 800), () async {
      var productLinesRequest = exchangeLineItems
          .map((e) => ProductLineRequest.fromProductLine(e))
          .toList();
      var totalReturnedValueResponse = await AsyncValue.guard(
        () => returnRepository.getTotalExchangeValue(productLinesRequest),
      );
      state = totalReturnedValueResponse
          .value!
          .totalReturnedValue
          .totalExchangeValue;
    });
  }
}
