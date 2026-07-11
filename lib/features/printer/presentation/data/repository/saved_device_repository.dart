import 'package:viydeb_cashier_pos/core/utils/shared_preferences/shared_preferences_provider.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/data/domain/printer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'saved_device_repository.g.dart';

class SavedDeviceRepository {
  final SharedPreferencesAsync sharedPreferences;
  final String key = 'device';

  const SavedDeviceRepository({required this.sharedPreferences});

  Future<void> saveSavedDevice(BluetoothInfo bluetoothInfo) async {
    final List<String> listOfString = [];
    listOfString.add(bluetoothInfo.name);
    listOfString.add(bluetoothInfo.macAdress);
    await sharedPreferences.setStringList(key, listOfString);
  }

  Future<BluetoothDevice?> getSavedDevice() async {
    final listOfString = await sharedPreferences.getStringList(key);
    if (listOfString == null) {
      return null;
    }
    final device = BluetoothDevice(
      deviceName: listOfString[0],
      deviceMAC: listOfString[1],
    );
    return device;
  }
}

@riverpod
SavedDeviceRepository deviceRepository(Ref ref) {
  return SavedDeviceRepository(
    sharedPreferences: ref.read(sharedPreferencesAsyncProvider),
  );
}
