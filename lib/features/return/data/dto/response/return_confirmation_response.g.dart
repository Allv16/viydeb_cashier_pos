// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_confirmation_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReturnConfirmationResponse _$ReturnConfirmationResponseFromJson(
  Map<String, dynamic> json,
) => _ReturnConfirmationResponse(
  message: json['message'] as String? ?? '',
  returnConfirmation: ReturnConfirmation.fromJson(
    json['data'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$ReturnConfirmationResponseToJson(
  _ReturnConfirmationResponse instance,
) => <String, dynamic>{
  'message': instance.message,
  'data': instance.returnConfirmation.toJson(),
};
