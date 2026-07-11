import 'package:viydeb_cashier_pos/features/cashier/data/repository/cashier_repository.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/product.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'get_product_by_barcode_notifier.g.dart';

@riverpod
class GetProductByBarcodeNotifier extends _$GetProductByBarcodeNotifier {
  @override
  FutureOr<void> build() {}

  Future<Product> get(String barcode) async {
    final repository = ref.read(cashierRepositoryProvider);
    state = const AsyncLoading();
    var response = await AsyncValue.guard(
      () => repository.getProductByBarcode(barcode: barcode),
    );
    state = response;

    return response.value!.product;
  }
}
