import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/foundation.dart';

/// Telefon raqamiga qo'ng'iroq qilish — native Android dialer orqali
class PhoneLauncher {
  PhoneLauncher._();

  /// tel: URI bilan native dialer ochadi
  static Future<bool> call(String phoneNumber) async {
    final cleaned = phoneNumber.replaceAll(RegExp(r'[^\d+]'), '');
    final uri = Uri(scheme: 'tel', path: cleaned);
    try {
      if (await canLaunchUrl(uri)) {
        return await launchUrl(uri);
      }
      debugPrint('[PhoneLauncher] Dialer ochilmadi: $cleaned');
      return false;
    } catch (e) {
      debugPrint('[PhoneLauncher] Xato: $e');
      return false;
    }
  }

  /// SMS yuborish
  static Future<bool> sms(String phoneNumber, {String? body}) async {
    final cleaned = phoneNumber.replaceAll(RegExp(r'[^\d+]'), '');
    final uri = Uri(
      scheme: 'sms',
      path: cleaned,
      queryParameters: body != null ? {'body': body} : null,
    );
    try {
      if (await canLaunchUrl(uri)) {
        return await launchUrl(uri);
      }
      return false;
    } catch (e) {
      debugPrint('[PhoneLauncher] SMS xato: $e');
      return false;
    }
  }

  /// Telegram deep-link
  static Future<bool> telegram(String username) async {
    final uri = Uri.parse('https://t.me/$username');
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('[PhoneLauncher] Telegram xato: $e');
      return false;
    }
  }
}
