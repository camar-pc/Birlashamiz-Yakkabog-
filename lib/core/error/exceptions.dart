/// Data qavati ishlatiladigan xato turlari (Exceptions → Failures ga aylantiriladi)
class ServerException implements Exception {
  final String message;
  final int? statusCode;
  ServerException({required this.message, this.statusCode});
}

class NetworkException implements Exception {
  final String message;
  NetworkException({this.message = 'Internet aloqasi yo\'q yoki server javob bermayapti'});
}

class CacheException implements Exception {
  final String message;
  CacheException({this.message = 'Kesh ma\'lumotlarini o\'qib bo\'lmadi'});
}

class AuthException implements Exception {
  final String message;
  AuthException({this.message = 'Autentifikatsiya xatosi'});
}

class PermissionException implements Exception {
  final String message;
  PermissionException({this.message = 'Ruxsat berilmagan'});
}

class TimeoutException implements Exception {
  final String message;
  TimeoutException({this.message = 'So\'rov vaqti tugadi'});
}

class UnknownException implements Exception {
  final String message;
  UnknownException({this.message = 'Noaniq xato'});
}
