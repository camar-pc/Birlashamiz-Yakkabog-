import 'package:intl/intl.dart';

/// Sana va vaqtni O'zbekcha formatda ko'rsatish
class DateFormatter {
  DateFormatter._();

  static const String _locale = 'uz';

  /// "10 Iyul, 2026" formati
  static String toFullDate(DateTime date) {
    final months = [
      'Yanvar', 'Fevral', 'Mart', 'Aprel', 'May', 'Iyun',
      'Iyul', 'Avgust', 'Sentabr', 'Oktabr', 'Noyabr', 'Dekabr',
    ];
    return '${date.day} ${months[date.month - 1]}, ${date.year}';
  }

  /// "10:30" vaqt formati
  static String toTime(DateTime date) {
    return DateFormat('HH:mm').format(date);
  }

  /// "10 Iyul 10:30"
  static String toShortDateTime(DateTime date) {
    return '${toFullDate(date)} ${toTime(date)}';
  }

  /// Qolgan vaqtni hisoblash (countdown uchun)
  static String remainingTime(DateTime expiresAt) {
    final now = DateTime.now();
    if (expiresAt.isBefore(now)) return "Tugagan";
    final diff = expiresAt.difference(now);
    if (diff.inDays > 0) return '${diff.inDays} kun qoldi';
    if (diff.inHours > 0) return '${diff.inHours} soat qoldi';
    if (diff.inMinutes > 0) return '${diff.inMinutes} daqiqa qoldi';
    return '${diff.inSeconds} soniya qoldi';
  }

  /// Vaqt oralig'i — "2 soat oldin", "3 kun oldin"
  static String timeAgo(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inSeconds < 60) return "Hozirgina";
    if (diff.inMinutes < 60) return "${diff.inMinutes} daqiqa oldin";
    if (diff.inHours < 24) return "${diff.inHours} soat oldin";
    if (diff.inDays < 7) return "${diff.inDays} kun oldin";
    return toFullDate(date);
  }

  /// ISO 8601 string'ni DateTime'ga aylantirish
  static DateTime? fromIso(String? isoString) {
    if (isoString == null) return null;
    try {
      return DateTime.parse(isoString).toLocal();
    } catch (_) {
      return null;
    }
  }

  /// DateTime'ni API uchun ISO string'ga aylantirish
  static String toIso(DateTime date) {
    return date.toUtc().toIso8601String();
  }
}
