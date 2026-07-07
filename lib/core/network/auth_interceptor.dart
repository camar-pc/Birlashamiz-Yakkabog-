import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

/// Bearer token'ni avtomatik ravishda barcha so'rovlarga qo'shadi.
/// Token yangilanishi kerak bo'lsa — refresh endpoint'ga murojaat qiladi.
class AuthInterceptor extends Interceptor {
  final SharedPreferences prefs;

  AuthInterceptor({required this.prefs});

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = prefs.getString(AppConstants.tokenKey);
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
      debugPrint('[Auth] Token qo\'shildi: ${options.uri}');
    }
    options.headers['Accept'] = 'application/json';
    options.headers['Content-Type'] = 'application/json';
    options.headers['X-App-Version'] = AppConstants.appVersion;
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      debugPrint('[Auth] 401 — Token yangilanmoqda...');
      final refreshed = await _tryRefreshToken(err.requestOptions);
      if (refreshed != null) {
        handler.resolve(refreshed);
        return;
      }
    }
    handler.next(err);
  }

  Future<Response?> _tryRefreshToken(RequestOptions original) async {
    try {
      final refreshToken = prefs.getString(AppConstants.refreshTokenKey);
      if (refreshToken == null) return null;

      final dio = Dio(BaseOptions(baseUrl: AppConstants.baseUrl));
      final response = await dio.post(
        '/auth/refresh',
        data: {'refresh_token': refreshToken},
      );

      final newToken = response.data['access_token'] as String?;
      if (newToken != null) {
        await prefs.setString(AppConstants.tokenKey, newToken);
        // Qayta so'rov
        original.headers['Authorization'] = 'Bearer $newToken';
        return await Dio().fetch(original);
      }
    } catch (e) {
      debugPrint('[Auth] Token yangilashda xato: $e');
    }
    return null;
  }
}
