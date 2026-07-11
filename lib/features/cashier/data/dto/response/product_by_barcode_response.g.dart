// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_by_barcode_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductByBarcodeResponse _$ProductByBarcodeResponseFromJson(
  Map<String, dynamic> json,
) => _ProductByBarcodeResponse(
  message: json['message'] as String,
  product: Product.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ProductByBarcodeResponseToJson(
  _ProductByBarcodeResponse instance,
) => <String, dynamic>{'message': instance.message, 'data': instance.product};
