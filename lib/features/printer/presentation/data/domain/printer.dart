import 'package:freezed_annotation/freezed_annotation.dart';

part 'printer.freezed.dart';
part 'printer.g.dart';

@freezed
abstract class BluetoothDevice with _$BluetoothDevice {
  factory BluetoothDevice({
    @JsonKey(name: 'printer_name') required String deviceName,
    @JsonKey(name: 'printer_address') required String deviceMAC,
  }) = _Printer;

  factory BluetoothDevice.fromJson(Map<String, dynamic> json) =>
      _$BluetoothDeviceFromJson(json);
}
