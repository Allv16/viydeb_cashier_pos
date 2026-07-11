import 'package:viydeb_cashier_pos/core/utils/shared_preferences/shared_preferences_provider.dart';
import 'package:viydeb_cashier_pos/features/auth/data/dto/store.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'saved_store_repository.g.dart';

class SavedStoreRepository {
  final SharedPreferencesAsync sharedPreferences;
  final String key = 'store';

  const SavedStoreRepository({required this.sharedPreferences});

  Future<void> saveStore(Store store) async {
    final List<String> listOfString = [];
    listOfString.add(store.id);
    listOfString.add(store.name);
    listOfString.add(store.code);
    await sharedPreferences.setStringList(key, listOfString);
  }

  Future<Store?> getSavedStore() async {
    final listOfString = await sharedPreferences.getStringList(key);
    if (listOfString == null) {
      return null;
    }
    final store = Store(
      id: listOfString[0],
      name: listOfString[1],
      code: listOfString[2],
    );
    return store;
  }

  Future<String> getSavedStoreId() async {
    final store = await getSavedStore();
    return store!.id;
  }
}

@riverpod
SavedStoreRepository savedStoreRepository(Ref ref) {
  return SavedStoreRepository(
    sharedPreferences: ref.read(sharedPreferencesAsyncProvider),
  );
}
