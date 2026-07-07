import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../constants/app_constants.dart';

/// Muvaffaqiyatsiz so'rovlarni avtomatik qayta yuboradi.
/// ERR_CONNECTION_REFUSED va tarmoq uzilishlari uchun moslashtirilgan.
class RetryInterceptor extends Interceptor {
  final Dio dio;
  final int maxRetries;
  final Duration retryDelay;

  RetryInterceptor({
    required this.dio,
    this.maxRetries = AppConstants.maxRetryAttempts,
    this.retryDelay = const Duration(milliseconds: AppConstants.retryDelayMs),
  });

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final shouldRetry = _isRetryableError(err);
    final attempt = _getAttemptCount(err.requestOptions);

    if (shouldRetry && attempt < maxRetries) {
      debugPrint(
        '[Retry] Urinish ${attempt + 1}/$maxRetries: ${err.requestOptions.uri}',
      );
      await Future.delayed(retryDelay * (attempt + 1));
      try {
        final options = err.requestOptions;
        options.extra['retryCount'] = attempt + 1;
        final response = await dio.fetch(options);
        handler.resolve(response);
        return;
      } catch (retryError) {
        if (retryError is DioException) {
          handler.next(retryError);
          return;
        }
      }
    }
    handler.next(err);
  }

  bool _isRetryableError(DioException err) {
    return err.type == DioExceptionType.connectionError ||
        err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        (err.response?.statusCode != null &&
            err.response!.statusCode! >= 500 &&
            err.response!.statusCode! < 600);
  }

  int _getAttemptCount(RequestOptions options) {
    return (options.extra['retryCount'] as int?) ?? 0;
  }
}
