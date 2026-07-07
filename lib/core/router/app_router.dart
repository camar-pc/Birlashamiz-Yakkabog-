import 'package:flutter/material.dart';
import '../../presentation/screens/splash/splash_screen.dart';
import '../../presentation/screens/dashboard/dashboard_screen.dart';
import '../../presentation/screens/announcements/announcements_screen.dart';
import '../../presentation/screens/announcements/announcement_detail_screen.dart';
import '../../presentation/screens/freight/freight_screen.dart';
import '../../presentation/screens/freight/freight_form_screen.dart';
import '../../presentation/screens/promos/promo_screen.dart';
import '../../presentation/screens/profile/profile_screen.dart';
import '../../domain/entities/announcement_entity.dart';

/// Ilovaning barcha yo'nalishlari — typed named route tizimi
class AppRouter {
  AppRouter._();

  static const String splash = '/';
  static const String dashboard = '/dashboard';
  static const String announcements = '/announcements';
  static const String announcementDetail = '/announcements/detail';
  static const String freight = '/freight';
  static const String freightForm = '/freight/form';
  static const String promos = '/promos';
  static const String profile = '/profile';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _fadeRoute(const SplashScreen(), settings);

      case dashboard:
        return _slideRoute(const DashboardScreen(), settings);

      case announcements:
        return _slideRoute(const AnnouncementsScreen(), settings);

      case announcementDetail:
        final entity = settings.arguments as AnnouncementEntity?;
        return _slideRoute(
          AnnouncementDetailScreen(announcement: entity),
          settings,
        );

      case freight:
        final initialTab = settings.arguments as int? ?? 0;
        return _slideRoute(
          FreightScreen(initialTabIndex: initialTab),
          settings,
        );

      case freightForm:
        final isShipper = settings.arguments as bool? ?? true;
        return _slideRoute(
          FreightFormScreen(isShipperMode: isShipper),
          settings,
        );

      case promos:
        return _slideRoute(const PromoScreen(), settings);

      case profile:
        return _slideRoute(const ProfileScreen(), settings);

      default:
        return _errorRoute(settings.name ?? '?');
    }
  }

  /// Shaffof o'tish animatsiyasi (Splash uchun)
  static PageRouteBuilder _fadeRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(
          opacity: CurvedAnimation(
            parent: animation,
            curve: Curves.easeInOut,
          ),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 400),
    );
  }

  /// Pastdan yuqoriga siljish animatsiyasi
  static PageRouteBuilder _slideRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeOutCubic;
        final tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );
        final slideTween = animation.drive(tween);
        return SlideTransition(
          position: slideTween,
          child: FadeTransition(
            opacity: animation.drive(
              Tween(begin: 0.7, end: 1.0).chain(CurveTween(curve: curve)),
            ),
            child: child,
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 350),
    );
  }

  static Route<dynamic> _errorRoute(String routeName) {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        body: Center(
          child: Text('Yo\'nalish topilmadi: $routeName'),
        ),
      ),
    );
  }
}
