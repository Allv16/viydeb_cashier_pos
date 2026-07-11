import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'product_search_query_notifier.g.dart';

@riverpod
class ProductSearchQueryNotifier extends _$ProductSearchQueryNotifier {
  Timer? _debouncerTimer;

  @override
  String build() {
    ref.onDispose(() {
      _debouncerTimer?.cancel();
    });

    return '';
  }

  void setQuery(String query) {
    if (_debouncerTimer != null) _debouncerTimer!.cancel();
    _debouncerTimer = Timer(const Duration(milliseconds: 800), () {
      state = query;
    });
  }
}
