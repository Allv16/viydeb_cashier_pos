// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'printer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Printer _$PrinterFromJson(Map<String, dynamic> json) => _Printer(
  deviceName: json['printer_name'] as String,
  deviceMAC: json['printer_address'] as String,
);

Map<String, dynamic> _$PrinterToJson(_Printer instance) => <String, dynamic>{
  'printer_name': instance.deviceName,
  'printer_address': instance.deviceMAC,
};
