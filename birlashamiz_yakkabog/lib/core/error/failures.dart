import 'package:equatable/equatable.dart';

/// Barcha xato turlari — Clean Architecture qavatida ishlatiladigan failure'lar
abstract class Failure extends Equatable {
  final String message;
  const Failure({required this.message});

  @override
  List<Object> get props => [message];
}

/// Tarmoq ulanishi yo'q yoki uzilgan
class NetworkFailure extends Failure {
  const NetworkFailure({super.message = 'Internet aloqasi yo\'q'});
}

/// Server qaytargan xato (4xx, 5xx)
class ServerFailure extends Failure {
  final int? statusCode;
  const ServerFailure({required super.message, this.statusCode});

  @override
  List<Object> get props => [message, statusCode ?? 0];
}

/// Autentifikatsiya xatosi — token tugagan yoki noto'g'ri
class AuthFailure extends Failure {
  const AuthFailure({super.message = 'Sessiya muddati tugadi'});
}

/// Lokal saqlash xatosi (Hive)
class CacheFailure extends Failure {
  const CacheFailure({super.message = 'Lokal ma\'lumotlarni o\'qib bo\'lmadi'});
}

/// Ruxsat yo'q (403)
class PermissionFailure extends Failure {
  const PermissionFailure({super.message = 'Ruxsat yo\'q'});
}

/// Noaniq / kutilmagan xato
class UnknownFailure extends Failure {
  const UnknownFailure({super.message = 'Noaniq xato yuz berdi'});
}

/// Ma'lumot topilmadi (404)
class NotFoundFailure extends Failure {
  const NotFoundFailure({super.message = 'Ma\'lumot topilmadi'});
}

/// Validatsiya xatosi
class ValidationFailure extends Failure {
  final Map<String, String>? fieldErrors;
  const ValidationFailure({required super.message, this.fieldErrors});
}
