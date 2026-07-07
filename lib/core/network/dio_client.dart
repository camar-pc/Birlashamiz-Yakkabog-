import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';
import '../error/exceptions.dart';
import 'auth_interceptor.dart';
import 'retry_interceptor.dart';

/// Asosiy Dio HTTP mijoz — barcha interceptorlar bilan.
class DioClient {
  late final Dio _dio;

  Dio get dio => _dio;

  DioClient({required SharedPreferences prefs}) {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        connectTimeout: const Duration(milliseconds: AppConstants.connectTimeoutMs),
        receiveTimeout: const Duration(milliseconds: AppConstants.receiveTimeoutMs),
        sendTimeout: const Duration(milliseconds: AppConstants.sendTimeoutMs),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    // Interceptorlarni qo'shish (tartib muhim!)
    _dio.interceptors.addAll([
      AuthInterceptor(prefs: prefs),
      RetryInterceptor(dio: _dio),
      _buildLogInterceptor(),
    ]);
  }

  LogInterceptor _buildLogInterceptor() {
    return LogInterceptor(
      requestBody: kDebugMode,
      responseBody: kDebugMode,
      error: true,
      logPrint: (obj) => debugPrint('[DioClient] $obj'),
    );
  }

  /// GET so'rovi
  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  /// POST so'rovi
  Future<Response> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  /// PUT so'rovi
  Future<Response> put(
    String path, {
    dynamic data,
    Options? options,
  }) async {
    try {
      return await _dio.put(path, data: data, options: options);
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  /// DELETE so'rovi
  Future<Response> delete(String path, {Options? options}) async {
    try {
      return await _dio.delete(path, options: options);
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  /// Multipart fayl yuklash
  Future<Response> uploadFiles(
    String path,
    FormData formData, {
    void Function(int, int)? onSendProgress,
  }) async {
    try {
      return await _dio.post(
        path,
        data: formData,
        onSendProgress: onSendProgress,
        options: Options(contentType: 'multipart/form-data'),
      );
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  /// DioException → custom Exception'ga aylantirish
  Exception _mapDioException(DioException e) {
    debugPrint('[DioClient] Xato: ${e.type} — ${e.message}');
    switch (e.type) {
      case DioExceptionType.connectionError:
        return NetworkException(
          message: 'Server bilan bog\'lanib bo\'lmadi (ERR_CONNECTION_REFUSED)',
        );
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return TimeoutException(message: 'So\'rov vaqti tugadi');
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        final message = _extractErrorMessage(e.response);
        if (statusCode == 401) {
          return AuthException(message: 'Sessiya muddati tugadi');
        } else if (statusCode == 403) {
          return PermissionException(message: 'Ruxsat yo\'q');
        } else if (statusCode == 404) {
          return ServerException(message: 'Topilmadi', statusCode: 404);
        }
        return ServerException(message: message, statusCode: statusCode);
      default:
        return UnknownException(message: e.message ?? 'Noaniq xato');
    }
  }

  String _extractErrorMessage(Response? response) {
    try {
      final data = response?.data;
      if (data is Map<String, dynamic>) {
        return data['message']?.toString() ??
            data['error']?.toString() ??
            'Server xatosi';
      }
    } catch (_) {}
    return 'Server xatosi: ${response?.statusCode}';
  }
}
