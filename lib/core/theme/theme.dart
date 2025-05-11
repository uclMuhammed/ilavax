library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../utils/constants.dart';

final isDarkTheme = StateProvider<bool>((ref) => false);

class AppTheme {
  static final lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary, // 3D7A84 - Koyu turkuaz
      onPrimary: AppColors.white,
      secondary: AppColors.secondary, // 78B8C2 - Orta turkuaz
      onSecondary: AppColors.white,
      tertiary: AppColors.tertiary, // 5A9DA8 - Açık turkuaz
      onTertiary: AppColors.white,
      error: AppColors.error,
      onError: AppColors.white,
      surface: AppColors.white, // D9D9D9 - Açık gri/beyaz
      onSurface: AppColors.black, // 0D0D0D - Siyah
    ),
    // Tipografi
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: AppConstants.headingLargeSize,
        fontWeight: FontWeight.bold,
        color: AppColors.black, // 0D0D0D - Siyah
      ),
      bodyLarge: TextStyle(
        fontSize: AppConstants.bodyLargeSize,
        fontWeight: FontWeight.normal,
        color: AppColors.black, // 0D0D0D - Siyah
      ),
    ),
    // Widget Temaları
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.buttonBorderRadius),
        ),
      ),
    ),
    // Text Button Theme
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primary,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    ),
    // Outlined Button Theme
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primary,
        side: const BorderSide(color: AppColors.primary),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.buttonBorderRadius),
        ),
      ),
    ),
    // Input Decoration Theme
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.symmetric(
          horizontal: AppConstants.defaultPadding,
          vertical: AppConstants.defaultPadding),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
        borderSide: const BorderSide(color: AppColors.grey),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
        borderSide: const BorderSide(color: AppColors.darkGrey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
        borderSide: const BorderSide(color: AppColors.primary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
        borderSide: const BorderSide(color: AppColors.error),
      ),
    ),
    // Checkbox Theme
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primary;
        }
        return AppColors.lightGrey;
      }),
    ),
    // Switch Theme
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primary;
        }
        return AppColors.grey;
      }),
      trackColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primary.withOpacity(0.5);
        }
        return AppColors.grey.withOpacity(0.5);
      }),
    ),
    // Radio Theme
    radioTheme: RadioThemeData(
      fillColor: MaterialStateProperty.resolveWith<Color>((states) {
        if (states.contains(MaterialState.selected)) {
          return AppColors.primary;
        }
        return AppColors.grey;
      }),
    ),
    // List Tile Theme
    listTileTheme: ListTileThemeData(
      tileColor: Colors.transparent,
      selectedTileColor: AppColors.primary.withOpacity(0.1),
      iconColor: AppColors.primary,
      textColor: AppColors.black,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),
    // Divider Theme
    dividerTheme: const DividerThemeData(
      color: AppColors.grey,
      thickness: 1,
      space: 16,
    ),
    // Chip Theme
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.grey,
      deleteIconColor: AppColors.black,
      labelStyle: const TextStyle(color: AppColors.black),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.chipBorderRadius),
      ),
    ),
    // Snackbar Theme
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.grey,
      contentTextStyle: const TextStyle(color: AppColors.white),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
      ),
      behavior: SnackBarBehavior.floating,
    ),
    // Dialog Theme
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
      ),
      titleTextStyle: const TextStyle(
        color: AppColors.black,
        fontSize: AppConstants.headingSmallSize,
        fontWeight: FontWeight.bold,
      ),
      contentTextStyle: const TextStyle(
        color: AppColors.black,
        fontSize: AppConstants.bodyLargeSize,
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.white,
      foregroundColor: AppColors.black,
      surfaceTintColor: AppColors.white,
      shadowColor: AppColors.white,
      elevation: 0,
      scrolledUnderElevation: 4,
      iconTheme: IconThemeData(
        color: AppColors.black,
      ),
      actionsIconTheme: IconThemeData(
        color: AppColors.black,
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.white,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.white,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.grey,
    ),
    visualDensity: VisualDensity.adaptivePlatformDensity,
  );

  static final darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: const ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors
          .secondary, // 78B8C2 - Orta turkuaz (karanlık temada daha açık renk)
      onPrimary: AppColors.black,
      secondary: AppColors.tertiary, // 5A9DA8 - Açık turkuaz
      onSecondary: AppColors.black,
      tertiary: AppColors.primary, // 3D7A84 - Koyu turkuaz
      onTertiary: Colors.white,
      error: AppColors.error,
      onError: AppColors.black,
      background: AppColors.black, // 0D0D0D - Siyah
      onBackground: Colors.white,
      surface: AppColors.black, // 0D0D0D - Siyah
      onSurface: Colors.white, // D9D9D9 - Açık gri/beyaz
    ),
    // Tipografi
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: AppConstants.headingLargeSize,
        fontWeight: FontWeight.bold,
        color: Colors.white, // Gerçek beyaz
      ),
      bodyLarge: TextStyle(
        fontSize: AppConstants.bodyLargeSize,
        fontWeight: FontWeight.normal,
        color: Colors.white, // Gerçek beyaz
      ),
    ),
    // Widget Temaları - Dark Mode
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.secondary,
        foregroundColor: AppColors.black,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.buttonBorderRadius),
        ),
      ),
    ),
    // Text Button Theme - Dark
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.secondary,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    ),
    // Outlined Button Theme - Dark
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.secondary,
        side: const BorderSide(color: AppColors.secondary),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.buttonBorderRadius),
        ),
      ),
    ),
    // Input Decoration Theme - Dark
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
        borderSide: const BorderSide(color: AppColors.grey),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
        borderSide: const BorderSide(color: AppColors.lightGrey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
        borderSide: const BorderSide(color: AppColors.secondary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
        borderSide: const BorderSide(color: AppColors.error),
      ),
    ),
    // Checkbox Theme - Dark
    checkboxTheme: CheckboxThemeData(
      fillColor: MaterialStateProperty.resolveWith<Color>((states) {
        if (states.contains(MaterialState.selected)) {
          return AppColors.secondary;
        }
        return AppColors.grey;
      }),
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(AppConstants.defaultBorderRadius / 2),
      ),
    ),
    // Switch Theme - Dark
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.secondary;
        }
        return AppColors.grey;
      }),
      trackColor: MaterialStateProperty.resolveWith<Color>((states) {
        if (states.contains(MaterialState.selected)) {
          return AppColors.secondary.withOpacity(0.5);
        }
        return AppColors.grey.withOpacity(0.5);
      }),
    ),
    // Radio Theme - Dark
    radioTheme: RadioThemeData(
      fillColor: MaterialStateProperty.resolveWith<Color>((states) {
        if (states.contains(MaterialState.selected)) {
          return AppColors.secondary;
        }
        return AppColors.grey;
      }),
    ),
    // List Tile Theme - Dark
    listTileTheme: ListTileThemeData(
      tileColor: Colors.transparent,
      selectedTileColor: AppColors.secondary.withOpacity(0.2),
      selectedColor: AppColors.secondary,
      iconColor: AppColors.secondary,
      textColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),
    // Divider Theme - Dark
    dividerTheme: const DividerThemeData(
      color: AppColors.grey,
      thickness: 1,
      space: 16,
    ),
    // Chip Theme - Dark
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.grey,
      deleteIconColor: Colors.white,
      labelStyle: const TextStyle(color: Colors.white),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.chipBorderRadius),
      ),
    ),
    // Snackbar Theme - Dark
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.grey,
      contentTextStyle: const TextStyle(color: Colors.white),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
      ),
      behavior: SnackBarBehavior.floating,
    ),
    // Dialog Theme - Dark
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.grey,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
      ),
      titleTextStyle: const TextStyle(
        color: Colors.white,
        fontSize: AppConstants.headingSmallSize,
        fontWeight: FontWeight.bold,
      ),
      contentTextStyle: const TextStyle(
        color: Colors.white,
        fontSize: AppConstants.bodyLargeSize,
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.grey,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.black,
      foregroundColor: Colors.white,
      elevation: 0,
      shadowColor: AppColors.grey,
      surfaceTintColor: AppColors.black,
      scrolledUnderElevation: 4,
      iconTheme: IconThemeData(
        color: Colors.white,
      ),
      actionsIconTheme: IconThemeData(
        color: Colors.white,
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.secondary,
      foregroundColor: AppColors.black,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.black,
      selectedItemColor: AppColors.secondary,
      unselectedItemColor: AppColors.grey,
    ),
    visualDensity: VisualDensity.adaptivePlatformDensity,
  );

  // Snackbar stilleri

  static SnackBar errorSnackBar(String message) => SnackBar(
        backgroundColor: AppColors.error,
        content: Text(message, style: const TextStyle(color: Colors.white)),
        duration: AppConstants.notificationDisplayDuration,
      );

  static SnackBar successSnackBar(String message) => SnackBar(
        backgroundColor: AppColors.success,
        content: Text(message, style: const TextStyle(color: Colors.white)),
        duration: AppConstants.notificationDisplayDuration,
      );

  static SnackBar warningSnackBar(String message) => SnackBar(
        backgroundColor: AppColors.warning,
        content: Text(message, style: const TextStyle(color: Colors.white)),
        duration: AppConstants.notificationDisplayDuration,
      );

  static SnackBar infoSnackBar(String message) => SnackBar(
        backgroundColor: AppColors.info,
        content: Text(message, style: const TextStyle(color: Colors.white)),
        duration: AppConstants.notificationDisplayDuration,
      );
}

// Tema sabitleri
class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
}

// Tema renkleri
class AppColors {
  // Ana renkler - Görseldeki renk paletinden
  static const primary = Color(0xFF3D7A84); // Koyu turkuaz
  static const secondary = Color(0xFF78B8C2); // Orta turkuaz
  static const tertiary = Color(0xFF5A9DA8); // Açık turkuaz

  // Nötr renkler - Görseldeki renk paletinden
  static const white = Colors.white; // Gerçek beyaz
  static const grey = Color(0xFF404040); // Gri
  static const black = Color(0xFF0D0D0D); // Siyah

  // Siyah tonları
  static const black87 = Colors.black87; // %87 siyah
  static const black54 = Colors.black54; // %54 siyah
  static const black45 = Colors.black45; // %45 siyah
  static const black38 = Colors.black38; // %38 siyah
  static const black26 = Colors.black26; // %26 siyah
  static const black12 = Colors.black12; // %12 siyah

  // Özel siyah tonları
  static const blackLight = Color(0xFF212121); // Açık siyah
  static const blackMedium = Color(0xFF121212); // Orta siyah
  static const blackDark = Color(0xFF000000); // Koyu siyah

  // Gri tonları
  static const lightGrey = Color(0xFFD9D9D9); // Açık gri (görseldeki beyaz)
  static const mediumGrey = Color(0xFF404040); // Orta gri (görseldeki gri)
  static const darkGrey = Color(0xFF0D0D0D); // Koyu gri (görseldeki siyah)

  // Metin renkleri
  static const darkText = Color(0xFF0D0D0D); // Aydınlık temada metin rengi
  static const lightText = Color(0xFFD9D9D9); // Karanlık temada metin rengi
  static const secondaryText = Color(0xFF404040); // İkincil metin rengi

  // Yüzey renkleri
  static const surface = Color(0xFFD9D9D9); // Aydınlık tema yüzey rengi
  static const surfaceDark = Color(0xFF0D0D0D); // Karanlık tema yüzey rengi

  // Durum renkleri
  static const error = Color(0xFFE53935);
  static const errorLight = Color(0xFFFFEBEE);
  static const success = Color(0xFF43A047);
  static const successLight = Color(0xFFE8F5E9);
  static const warning = Color(0xFFFFA000);
  static const warningLight = Color(0xFFFFF3E0);
  static const info = Color(0xFF1976D2);
  static const infoLight = Color(0xFFE3F2FD);
}
