import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class ErrorState extends StatelessWidget {
  final String title;
  final String subtitle;
  final Object error;
  final VoidCallback? onRetry; // Optional retry callback

  const ErrorState({
    super.key,
    this.title = 'Terjadi Kesalahan', // Default title
    this.subtitle = 'Coba lagi nanti', // Default subtitle
    required this.error,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDioError = error is DioException;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Error Icon
          Icon(Icons.error_outline, color: theme.colorScheme.error, size: 64),
          verticalMarginDefault(),

          // Title
          titleMediumText(title),

          // Subtitle
          if (isDioError)
            _buildDioErrorSubtitle(error as DioException)
          else
            bodyMediumText(subtitle),

          // Retry Button (if applicable)
          if (onRetry != null) ...[
            verticalMarginDefault(),
            FilledButton(onPressed: onRetry, child: Text('Coba Lagi')),
          ],
        ],
      ),
    );
  }

  // Helper method to build subtitle for DioException
  Widget _buildDioErrorSubtitle(DioException error) {
    switch (error.type) {
      case DioExceptionType.badCertificate:
        return bodyMediumText('Sertifikat tidak valid');
      case DioExceptionType.connectionError:
        return bodyMediumText(
          'Tidak ada koneksi internet, periksa koneksi internet Anda',
        );
      case DioExceptionType.connectionTimeout:
        return bodyMediumText('Koneksi timeout');
      case DioExceptionType.receiveTimeout:
        return bodyMediumText('Timeout saat menerima data');
      case DioExceptionType.sendTimeout:
        return bodyMediumText('Timeout saat mengirim data');
      case DioExceptionType.badResponse:
        return bodyMediumText('Respons server tidak valid');
      case DioExceptionType.cancel:
        return bodyMediumText('Permintaan dibatalkan');
      case DioExceptionType.unknown:
        return bodyMediumText('Terjadi kesalahan tidak diketahui');
      default:
        return bodyMediumText('Terjadi kesalahan');
    }
  }
}
