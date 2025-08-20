import 'package:core/core.dart';
import 'package:flutter/material.dart';

class AppTheme {
  // Light Theme ------------------------------------------------------------
  static final lightTheme = ThemeData(
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: CupertinoPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      },
    ),
    visualDensity: VisualDensity.adaptivePlatformDensity,
    brightness: Brightness.light,
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: AppColors.white,
      secondary: AppColors.secondary,
      onSecondary: AppColors.white,
      tertiary: AppColors.tertiary,
      onTertiary: AppColors.white,
      error: AppColors.error,
      onError: AppColors.white,
      surface: AppColors.white,
      onSurface: AppColors.blackLight,
      outline: AppColors.lightGrey,
      outlineVariant: AppColors.grey,
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: AppConstants.largeHeadingSize,
        fontWeight: FontWeight.bold,
        color: AppColors.black,
      ),
      bodyLarge: TextStyle(
        fontSize: AppConstants.largeBodySize,
        fontWeight: FontWeight.normal,
        color: AppColors.black,
      ),
    ),
    // ------------------------------------------------------------------------

    // Elevated Button Theme -------------------------------------------------
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
        ),
      ),
    ),
    // ------------------------------------------------------------------------

    // Text Button Theme -----------------------------------------------------
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primary,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    ),
    // ------------------------------------------------------------------------

    // Outlined Button Theme --------------------------------------------------
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primary,
        side: const BorderSide(color: AppColors.primary),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
        ),
      ),
    ),
    // ------------------------------------------------------------------------

    // Input Decoration Theme -------------------------------------------------
    inputDecorationTheme: InputDecorationTheme(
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
    // ------------------------------------------------------------------------

    // Checkbox Theme --------------------------------------------------------
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primary;
        }
        return AppColors.lightGrey;
      }),
    ),
    // ------------------------------------------------------------------------

    // Switch Theme ----------------------------------------------------------
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primary;
        }
        return AppColors.grey;
      }),
      trackColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primary.withValues(alpha: 0.5);
        }
        return AppColors.grey.withValues(alpha: 0.5);
      }),
    ),
    // ------------------------------------------------------------------------

    // Radio Theme ------------------------------------------------------------
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primary;
        }
        return AppColors.grey;
      }),
    ),
    // ------------------------------------------------------------------------

    // List Tile Theme --------------------------------------------------------
    listTileTheme: ListTileThemeData(
      tileColor: Colors.transparent,
      selectedTileColor: AppColors.primary.withValues(alpha: 0.1),
      iconColor: AppColors.primary,
      textColor: AppColors.black,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),
    // ------------------------------------------------------------------------

    // Divider Theme ----------------------------------------------------------
    dividerTheme: const DividerThemeData(
      color: AppColors.grey,
      thickness: 1,
      space: 16,
    ),
    // ------------------------------------------------------------------------

    // Chip Theme -------------------------------------------------------------
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.grey,
      deleteIconColor: AppColors.black,
      labelStyle: const TextStyle(color: AppColors.black),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
      ),
    ),
    // ------------------------------------------------------------------------

    // SnackBar Theme ---------------------------------------------------------
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.grey,
      contentTextStyle: const TextStyle(color: AppColors.white),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
      ),
      behavior: SnackBarBehavior.floating,
    ),
    // ------------------------------------------------------------------------

    // Dialog Theme ------------------------------------------------------------
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
      ),
      titleTextStyle: const TextStyle(
        color: AppColors.black,
        fontSize: AppConstants.defaultHeadingSize,
        fontWeight: FontWeight.bold,
      ),
      contentTextStyle: const TextStyle(
        color: AppColors.black,
        fontSize: AppConstants.largeBodySize,
      ),
    ),
    // ------------------------------------------------------------------------

    // Card Theme -------------------------------------------------------------
    cardTheme: CardThemeData(
      color: AppColors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
      ),
    ),
    // ------------------------------------------------------------------------

    // AppBar Theme ------------------------------------------------------------
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.transparent,
      surfaceTintColor: AppColors.white,
      shadowColor: AppColors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      iconTheme: IconThemeData(color: AppColors.black),
      actionsIconTheme: IconThemeData(color: AppColors.black),
    ),
    // ------------------------------------------------------------------------

    // Floating Action Button Theme -------------------------------------------
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.white,
    ),
    // ------------------------------------------------------------------------

    // Bottom Navigation Bar Theme -------------------------------------------
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      elevation: 0,
      backgroundColor: AppColors.white,
      selectedItemColor: AppColors.tertiary,
      unselectedItemColor: AppColors.black,
    ),
    // ------------------------------------------------------------------------
  );

  //
  // ------------------------------------------------------------------------
  //

  // Dark Theme ------------------------------------------------------------
  static final darkTheme = ThemeData(
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: CupertinoPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      },
    ),
    visualDensity: VisualDensity.adaptivePlatformDensity,
    brightness: Brightness.dark,
    colorScheme: const ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.primary,
      onPrimary: AppColors.black,
      secondary: AppColors.secondary,
      onSecondary: AppColors.black,
      tertiary: AppColors.tertiary,
      onTertiary: Colors.black,
      error: AppColors.error,
      onError: AppColors.black,
      surface: AppColors.black,
      onSurface: Colors.white,
      outline: AppColors.mediumGrey,
      outlineVariant: AppColors.grey,
    ),

    // Text Theme -------------------------------------------------------------
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: AppConstants.largeHeadingSize,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      bodyLarge: TextStyle(
        fontSize: AppConstants.largeBodySize,
        fontWeight: FontWeight.normal,
        color: Colors.white,
      ),
    ),
    // ------------------------------------------------------------------------

    // Elevated Button Theme -------------------------------------------------
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.black,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
        ),
      ),
    ),
    // ------------------------------------------------------------------------

    // Text Button Theme -----------------------------------------------------
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.secondary,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    ),
    // ------------------------------------------------------------------------

    // Outlined Button Theme --------------------------------------------------
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.secondary,
        side: const BorderSide(color: AppColors.secondary),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
        ),
      ),
    ),
    // ------------------------------------------------------------------------

    // Input Decoration Theme -------------------------------------------------
    inputDecorationTheme: InputDecorationTheme(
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
    // ------------------------------------------------------------------------

    // Checkbox Theme --------------------------------------------------------
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.secondary;
        }
        return AppColors.grey;
      }),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          AppConstants.defaultBorderRadius / 2,
        ),
      ),
    ),
    // ------------------------------------------------------------------------

    // Switch Theme ----------------------------------------------------------
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.secondary;
        }
        return AppColors.grey;
      }),
      trackColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.secondary.withValues(alpha: 0.5);
        }
        return AppColors.grey.withValues(alpha: 0.5);
      }),
    ),
    // ------------------------------------------------------------------------

    // Radio Theme ------------------------------------------------------------
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.secondary;
        }
        return AppColors.grey;
      }),
    ),
    // ------------------------------------------------------------------------

    // List Tile Theme --------------------------------------------------------
    listTileTheme: ListTileThemeData(
      tileColor: Colors.transparent,
      selectedTileColor: AppColors.secondary.withValues(alpha: 0.2),
      selectedColor: AppColors.secondary,
      iconColor: AppColors.secondary,
      textColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),
    // ------------------------------------------------------------------------

    // Divider Theme ----------------------------------------------------------
    dividerTheme: const DividerThemeData(
      color: AppColors.grey,
      thickness: 1,
      space: 16,
    ),
    // ------------------------------------------------------------------------

    // Chip Theme -------------------------------------------------------------
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.grey,
      deleteIconColor: AppColors.white,
      labelStyle: const TextStyle(color: AppColors.white),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
      ),
    ),
    // ------------------------------------------------------------------------

    // SnackBar Theme ---------------------------------------------------------
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.grey,
      contentTextStyle: const TextStyle(color: AppColors.white),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
      ),
      behavior: SnackBarBehavior.floating,
    ),
    // ------------------------------------------------------------------------

    // Dialog Theme ------------------------------------------------------------
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.grey,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
      ),
      titleTextStyle: const TextStyle(
        color: AppColors.white,
        fontSize: AppConstants.defaultHeadingSize,
        fontWeight: FontWeight.bold,
      ),
      contentTextStyle: const TextStyle(
        color: AppColors.white,
        fontSize: AppConstants.largeBodySize,
      ),
    ),
    // ------------------------------------------------------------------------

    // Card Theme -------------------------------------------------------------
    cardTheme: CardThemeData(
      color: AppColors.grey,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
      ),
    ),
    // ------------------------------------------------------------------------

    // AppBar Theme ------------------------------------------------------------
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      iconTheme: IconThemeData(color: AppColors.white),
      actionsIconTheme: IconThemeData(color: AppColors.white),
    ),
    // ------------------------------------------------------------------------

    // Floating Action Button Theme -------------------------------------------
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.secondary,
      foregroundColor: AppColors.black,
    ),
    // ------------------------------------------------------------------------

    // Bottom Navigation Bar Theme -------------------------------------------
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      elevation: 0,
      backgroundColor: AppColors.black,
      selectedItemColor: AppColors.secondary,
      unselectedItemColor: AppColors.lightGrey,
    ),
    // ------------------------------------------------------------------------
  );
  // ------------------------------------------------------------------------
}

class AppColors {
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

  static const famber = Colors.amber;
  static const iamber = Color(0xffffc107);
  static const fblack = Colors.black;
  static const iblack = Color(0xff000000);
  static const fblue = Colors.blue;
  static const iblue = Color(0xff2196f3);
  static const fbrown = Colors.brown;
  static const ibrown = Color(0xff795548);
  static const fcyan = Colors.cyan;
  static const icyan = Color(0xff00bcd4);
  static const fgreen = Colors.green;
  static const igreen = Color(0xff4caf50);
  static const fgrey = Colors.grey;
  static const igrey = Color(0xff9e9e9e);
  static const findigo = Colors.indigo;
  static const iindigo = Color(0xff3f51b5);
  static const flime = Colors.lime;
  static const ilime = Color(0xffcddc39);
  static const forange = Colors.orange;
  static const iorange = Color(0xffff9800);
  static const fpink = Colors.pink;
  static const ipink = Color(0xffff4081);
  static const fpurple = Colors.purple;
  static const ipurple = Color(0xff9c27b0);
  static const fred = Colors.red;
  static const ired = Color(0xfff44336);
  static const fteal = Colors.teal;
  static const iteal = Color(0xff009688);
  static const fwhite = Colors.white;
  static const iwhite = Color(0xffffffff);
  static const fyellow = Colors.yellow;
  static const iyellow = Color(0xffffeb3b);
}
