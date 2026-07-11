import 'dart:async';

import 'package:viydeb_cashier_pos/features/return/data/repository/return_repository.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return_line_item.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/notifier/return_line_items_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'total_return_line_items_notifier.g.dart';

@riverpod
class TotalReturnLineItemsNotifier extends _$TotalReturnLineItemsNotifier {
  Timer? _debouncerTimer;

  @override
  double build() {
    ref.onDispose(() {
      _debouncerTimer?.cancel();
    });
    return 0;
  }

  void setTotalReturnLineItems() async {
    final recieptLineItems = ref.read(returnLineItemsNotifierProvider);
    final returnRepository = ref.watch(returnRepositoryProvider);
    if (_debouncerTimer != null) _debouncerTimer!.cancel();
    _debouncerTimer = Timer(const Duration(milliseconds: 800), () async {
      var returnLineItems = recieptLineItems
          .map((e) => ReturnLineItem.fromRecieptLineItem(e))
          .toList();
      var totalReturnedValueResponse = await returnRepository
          .getTotalReturnedValue(returnLineItems);
      state = totalReturnedValueResponse.totalReturnedValue.totalReturnedValue;
    });
  }
}
