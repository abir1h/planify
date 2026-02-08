import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

enum ThemeModeType {
  light,
  dark,
  system,
}

class ThemeNotifier extends StateNotifier<ThemeModeType> {
  ThemeNotifier() : super(ThemeModeType.system) {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final themeModeString = prefs.getString(AppConstants.themeModeKey);
    if (themeModeString != null) {
      state = ThemeModeType.values.firstWhere(
        (e) => e.name == themeModeString,
        orElse: () => ThemeModeType.system,
      );
    }
  }

  Future<void> setTheme(ThemeModeType themeMode) async {
    state = themeMode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.themeModeKey, themeMode.name);
  }

  ThemeMode getThemeMode() {
    switch (state) {
      case ThemeModeType.light:
        return ThemeMode.light;
      case ThemeModeType.dark:
        return ThemeMode.dark;
      case ThemeModeType.system:
        return ThemeMode.system;
    }
  }
}

final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeModeType>(
  (ref) => ThemeNotifier(),
);
