import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String themeModeKey = 'theme_mode';

final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeMode>((ref) {
  return ThemeNotifier();
});

class ThemeNotifier extends StateNotifier<ThemeMode> {
  ThemeNotifier() : super(ThemeMode.system) {
    _loadThemeMode();
  }

  void _loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final themeIndex = prefs.getInt(themeModeKey) ?? 0;
    state = ThemeMode.values[themeIndex];
  }

  Future<void> setThemeMode(ThemeMode themeMode) async {
    state = themeMode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(themeModeKey, themeMode.index);
  }

  void toggleTheme() {
    if (state == ThemeMode.light) {
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarBrightness: Brightness.dark,
          statusBarIconBrightness: Brightness.dark,
          systemNavigationBarColor: Colors.transparent,
          systemNavigationBarDividerColor: Colors.transparent,
          systemNavigationBarIconBrightness: Brightness.dark,
        ),
      );
    } else if (state == ThemeMode.dark) {
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarBrightness: Brightness.light,
          statusBarIconBrightness: Brightness.light,
          systemNavigationBarColor: Colors.transparent,
          systemNavigationBarDividerColor: Colors.transparent,
          systemNavigationBarIconBrightness: Brightness.light,
        ),
      );
    } else if (state == ThemeMode.system) {
      final Brightness brightness = WidgetsBinding.instance.window.platformBrightness;
      if (brightness == Brightness.light) {
        SystemChrome.setSystemUIOverlayStyle(
          SystemUiOverlayStyle.dark.copyWith(
            statusBarColor: Colors.transparent,
            statusBarBrightness: Brightness.dark,
            statusBarIconBrightness: Brightness.dark,
            systemNavigationBarColor: Colors.transparent,
            systemNavigationBarDividerColor: Colors.transparent,
            systemNavigationBarIconBrightness: Brightness.dark,
          ),
        );
      } else {
        SystemChrome.setSystemUIOverlayStyle(
          const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarBrightness: Brightness.light,
            statusBarIconBrightness: Brightness.light,
            systemNavigationBarColor: Colors.transparent,
            systemNavigationBarDividerColor: Colors.transparent,
            systemNavigationBarIconBrightness: Brightness.light,
          ),
        );
      }
    }
  }
}

final themeModeProvider = Provider<ThemeMode>((ref) {
  switch (ref.watch(themeProvider)) {
    case ThemeMode.light:
      return ThemeMode.light;
    case ThemeMode.dark:
      return ThemeMode.dark;
    case ThemeMode.system:
      return ThemeMode.system;
  }
});

class ApplColors {
  static const transparent = Colors.transparent;
  static const primary = Color(0xFF3D7A84);
  static const secondary = Color(0xFF78B8C2);
  static const tertiary = Color(0xFF5A9DA8);

  static const white = Colors.white;
  static const grey = Color(0xFF404040);
  static const black = Color(0xFF0D0D0D);

  static const black87 = Colors.black87;
  static const black54 = Colors.black54;
  static const black45 = Colors.black45;
  static const black38 = Colors.black38;
  static const black26 = Colors.black26;
  static const black12 = Colors.black12;

  static const blackLight = Color(0xFF212121);
  static const blackMedium = Color(0xFF121212);
  static const blackDark = Color(0xFF000000);

  static const lightGrey = Color(0xFFD9D9D9);
  static const mediumGrey = Color(0xFF404040);
  static const darkGrey = Color(0xFF0D0D0D);

  static const darkText = Color(0xFF0D0D0D);
  static const lightText = Color(0xFFD9D9D9);
  static const secondaryText = Color(0xFF404040);

  static const surface = Color(0xFFD9D9D9);
  static const surfaceDark = Color(0xFF0D0D0D);

  static const error = Color(0xFFE53935);
  static const errorLight = Color(0xFFFFEBEE);
  static const success = Color(0xFF43A047);
  static const successLight = Color(0xFFE8F5E9);
  static const warning = Color(0xFFFFA000);
  static const warningLight = Color(0xFFFFF3E0);
  static const info = Color(0xFF1976D2);
  static const infoLight = Color(0xFFE3F2FD);
}
