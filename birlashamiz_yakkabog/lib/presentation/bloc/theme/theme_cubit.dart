import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/app_constants.dart';

/// Tema holati — Light yoki Dark
enum AppThemeMode { light, dark }

/// Tema o'zgartirish Cubit'i — SharedPreferences ga saqlaydi
class ThemeCubit extends Cubit<AppThemeMode> {
  final SharedPreferences prefs;

  ThemeCubit({required this.prefs}) : super(_loadSaved(prefs));

  static AppThemeMode _loadSaved(SharedPreferences prefs) {
    final saved = prefs.getString(AppConstants.themeModeKey);
    if (saved == 'dark') return AppThemeMode.dark;
    return AppThemeMode.light;
  }

  void toggleTheme() {
    if (state == AppThemeMode.light) {
      switchToDark();
    } else {
      switchToLight();
    }
  }

  void switchToLight() {
    prefs.setString(AppConstants.themeModeKey, 'light');
    emit(AppThemeMode.light);
  }

  void switchToDark() {
    prefs.setString(AppConstants.themeModeKey, 'dark');
    emit(AppThemeMode.dark);
  }

  ThemeMode get themeMode {
    return state == AppThemeMode.dark ? ThemeMode.dark : ThemeMode.light;
  }

  bool get isDark => state == AppThemeMode.dark;
}
