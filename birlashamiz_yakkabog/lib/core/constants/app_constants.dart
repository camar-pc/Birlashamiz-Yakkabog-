/// Ilova bo'yicha global konstantalar
class AppConstants {
  AppConstants._();

  // ── API Configuration ──────────────────────────────────────────────────
  static const String baseUrl = 'https://api.birlashamiz-yakkabog.uz/api/v1';
  static const int connectTimeoutMs = 15000;
  static const int receiveTimeoutMs = 15000;
  static const int sendTimeoutMs = 15000;
  static const int maxRetryAttempts = 3;
  static const int retryDelayMs = 1000;

  // ── Auth ───────────────────────────────────────────────────────────────
  static const String tokenKey = 'bearer_token';
  static const String refreshTokenKey = 'refresh_token';

  // ── Hive Box Names ─────────────────────────────────────────────────────
  static const String announcementBox = 'announcements_box';
  static const String freightBox = 'freight_box';
  static const String promoBox = 'promos_box';
  static const String profileBox = 'profile_box';
  static const String settingsBox = 'settings_box';

  // ── Hive Type IDs ──────────────────────────────────────────────────────
  static const int announcementTypeId = 0;
  static const int freightTypeId = 1;
  static const int promoTypeId = 2;
  static const int profileTypeId = 3;

  // ── Pagination ─────────────────────────────────────────────────────────
  static const int defaultPageSize = 20;
  static const int promoCarouselAutoplayMs = 4000;

  // ── Image Upload ───────────────────────────────────────────────────────
  static const int maxImageCount = 5;
  static const int imageQuality = 75;
  static const int maxImageWidthPx = 1080;
  static const int maxImageHeightPx = 1080;

  // ── Theme ─────────────────────────────────────────────────────────────
  static const String themeModeKey = 'theme_mode';
  static const String selectedRegionKey = 'selected_region';

  // ── App Info ──────────────────────────────────────────────────────────
  static const String appName = "Birlashamiz Yakkabog'";
  static const String appVersion = '1.0.0';
  static const String supportPhone = '+998901234567';
}
