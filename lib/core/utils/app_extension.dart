import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

extension AsyncValueUI on AsyncValue {
  void showSnackbarOnError(BuildContext context) {
    if (!isLoading && hasError) {
      final dioError = error as DioException;
      switch (dioError.response!.statusCode) {
        case 401:
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Unauthorized'),
              duration: Duration(seconds: 6),
            ),
          );
          break;
        case 403:
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Forbidden'),
              duration: Duration(seconds: 6),
            ),
          );
          break;
        case 404:
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: AppColors.errorSurface,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  titleMediumText("Error ${dioError.response!.statusCode}"),
                  bodySmallText(dioError.response!.data['message']),
                ],
              ),
              duration: Duration(seconds: 6),
            ),
          );
          break;
        case 500:
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Internal Server Error'),
              duration: Duration(seconds: 6),
            ),
          );
          break;
        default:
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: AppColors.errorSurface,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  titleMediumText("Error ${dioError.response!.statusCode}"),
                  bodySmallText(dioError.response!.data['message']),
                ],
              ),
              duration: Duration(seconds: 6),
            ),
          );
      }
    }
  }
}
