import 'package:flutter/material.dart';

class VintageTheme {
  static final vintageTheme = ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: VintageColors.primaryBrown,
      onPrimary: VintageColors.white,
      primaryContainer: VintageColors.primaryContainer,
      onPrimaryContainer: VintageColors.accentVariant,
      secondary: VintageColors.secondaryBrown,
      onSecondary: VintageColors.white,
      secondaryContainer: VintageColors.secondaryContainer,
      onSecondaryContainer: VintageColors.white,
      tertiary: VintageColors.tertiaryBrown,
      onTertiary: VintageColors.white,
      tertiaryContainer: VintageColors.tertiaryContainer,
      onTertiaryContainer: VintageColors.accentLight,
      error: VintageColors.error,
      onError: VintageColors.white,
      errorContainer: VintageColors.errorLight,
      onErrorContainer: VintageColors.white,
      surface: VintageColors.surfaceLight,
      onSurface: VintageColors.textPrimary,
      surfaceContainerHighest: VintageColors.surfaceContainer,
      onSurfaceVariant: VintageColors.textSecondary,
      outline: VintageColors.textTertiary,
      outlineVariant: VintageColors.borderLight,
      shadow: VintageColors.black,
      scrim: VintageColors.black,
      inverseSurface: VintageColors.accentDark,
      inversePrimary: VintageColors.primaryContainer,
    ),
    scaffoldBackgroundColor: VintageColors.backgroundLight,

    // AppBar Theme
    appBarTheme: AppBarTheme(
      backgroundColor: VintageColors.backgroundLight,
      foregroundColor: VintageColors.textPrimary,
      elevation: 0,
      shadowColor: VintageColors.transparent,
      surfaceTintColor: VintageColors.transparent,
    ),

    // Button Themes
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: VintageColors.primaryBrown,
        foregroundColor: VintageColors.white,
        elevation: 2,
        shadowColor: VintageColors.shadowMedium,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: VintageColors.primaryBrown,
        side: const BorderSide(color: VintageColors.primaryBrown, width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: VintageColors.primaryBrown,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    ),

    // Input Decoration Theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: VintageColors.surfaceLight,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: VintageColors.borderLight),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: VintageColors.borderLight),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: VintageColors.primaryBrown, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: VintageColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: VintageColors.error, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    ),

    // Card Theme
    cardTheme: CardThemeData(
      color: VintageColors.surfaceLight,
      elevation: 2,
      shadowColor: VintageColors.shadowLight,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.all(8),
    ),

    // List Tile Theme
    listTileTheme: ListTileThemeData(
      tileColor: VintageColors.surfaceLight,
      selectedTileColor: VintageColors.primaryContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),

    // Dialog Theme
    dialogTheme: DialogThemeData(
      backgroundColor: VintageColors.backgroundDialog,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 0,
    ),

    // Bottom Sheet Theme
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: VintageColors.surfaceLight,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      elevation: 0,
    ),
  );

  static final vintageDarkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme(
      brightness: Brightness.dark,
      primary: VintageColors.primaryLight,
      onPrimary: VintageColors.accentLight,
      primaryContainer: VintageColors.primaryContainer,
      onPrimaryContainer: VintageColors.accentVariant,
      secondary: VintageColors.secondaryLight,
      onSecondary: VintageColors.accentLight,
      secondaryContainer: VintageColors.secondaryContainer,
      onSecondaryContainer: VintageColors.accentLight,
      tertiary: VintageColors.tertiaryLight,
      onTertiary: VintageColors.accentLight,
      tertiaryContainer: VintageColors.tertiaryContainer,
      onTertiaryContainer: VintageColors.accentLight,
      error: VintageColors.errorLight,
      onError: VintageColors.accentLight,
      errorContainer: VintageColors.errorDark,
      onErrorContainer: VintageColors.black,
      surface: VintageColors.surfaceDark,
      onSurface: VintageColors.textPrimaryDark,
      surfaceContainerHighest: VintageColors.surfaceContainerDark,
      onSurfaceVariant: VintageColors.textSecondaryDark,
      outline: VintageColors.textTertiaryDark,
      outlineVariant: VintageColors.borderDark,
      shadow: VintageColors.black,
      scrim: VintageColors.black,
      inverseSurface: VintageColors.textPrimaryDark,
      inversePrimary: VintageColors.primaryBrown,
    ),

    scaffoldBackgroundColor: VintageColors.backgroundDark,

    // AppBar Theme
    appBarTheme: AppBarTheme(
      backgroundColor: VintageColors.backgroundDark,
      foregroundColor: VintageColors.textTitleDark,
      elevation: 0,
      centerTitle: true,
      shadowColor: VintageColors.transparent,
      surfaceTintColor: VintageColors.transparent,
    ),

    // Button Themes
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: VintageColors.primaryLight,
        foregroundColor: VintageColors.accentLight,
        elevation: 2,
        shadowColor: VintageColors.shadowDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
    ),
    // Dialog Theme
    dialogTheme: DialogThemeData(
      backgroundColor: VintageColors.surfaceVariant,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 0,
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: VintageColors.primaryLight,
        side: const BorderSide(color: VintageColors.primaryLight, width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: VintageColors.primaryLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    ),

    // Input Decoration Theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: VintageColors.surfaceVariant,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: VintageColors.borderDark),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: VintageColors.borderDark),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: VintageColors.primaryLight, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: VintageColors.errorLight),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: VintageColors.errorLight, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    ),

    // Card Theme
    cardTheme: CardThemeData(
      color: VintageColors.surfaceVariant,
      elevation: 2,
      shadowColor: VintageColors.shadowDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.all(8),
    ),

    // List Tile Theme
    listTileTheme: ListTileThemeData(
      tileColor: VintageColors.surfaceVariant,
      selectedTileColor: VintageColors.surfaceContainerDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),

    // Floating Action Button Theme
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: VintageColors.primaryBrown,
      foregroundColor: VintageColors.accentLight,
      elevation: 4,
    ),

    // Bottom Navigation Bar Theme
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: VintageColors.surfaceVariant,
      selectedItemColor: VintageColors.primaryLight,
      unselectedItemColor: VintageColors.textTertiaryDark,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
    ),

    // Tab Bar Theme
    tabBarTheme: TabBarThemeData(
      labelColor: VintageColors.primaryLight,
      unselectedLabelColor: VintageColors.textTertiaryDark,
      indicator: const UnderlineTabIndicator(
        borderSide: BorderSide(color: VintageColors.primaryLight, width: 2),
      ),
    ),

    // Chip Theme
    chipTheme: ChipThemeData(
      backgroundColor: VintageColors.surfaceContainerDark,
      selectedColor: VintageColors.primaryBrown,
      disabledColor: VintageColors.accentDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    ),

    // Switch Theme
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return VintageColors.primaryLight;
        }
        return VintageColors.surfaceContainerDark;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return VintageColors.primaryBrown;
        }
        return VintageColors.accentDark;
      }),
    ),

    // Checkbox Theme
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return VintageColors.primaryLight;
        }
        return VintageColors.transparent;
      }),
      checkColor: WidgetStateProperty.all(VintageColors.accentLight),
      side: const BorderSide(color: VintageColors.borderVariantDark, width: 2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
      ),
    ),

    // Radio Theme
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return VintageColors.primaryLight;
        }
        return VintageColors.borderVariantDark;
      }),
    ),

    // Slider Theme
    sliderTheme: const SliderThemeData(
      activeTrackColor: VintageColors.primaryLight,
      inactiveTrackColor: VintageColors.surfaceContainerDark,
      thumbColor: VintageColors.primaryLight,
      overlayColor: VintageColors.overlaySecondary,
      valueIndicatorColor: VintageColors.primaryLight,
    ),

    // Progress Indicator Theme
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: VintageColors.primaryLight,
      linearTrackColor: VintageColors.surfaceContainerDark,
      circularTrackColor: VintageColors.surfaceContainerDark,
    ),

    // Bottom Sheet Theme
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: VintageColors.surfaceVariant,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      elevation: 0,
    ),

    // Snack Bar Theme
    snackBarTheme: SnackBarThemeData(
      backgroundColor: VintageColors.surfaceContainerDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      behavior: SnackBarBehavior.floating,
    ),

    // Divider Theme
    dividerTheme: const DividerThemeData(
      color: VintageColors.borderDark,
      thickness: 1,
      space: 16,
    ),
  );
}

class VintageColors {
  // Primary Colors
  static const Color primaryBrown = Color(0xFF6B5D42);
  static const Color primaryLight = Color(0xFFF4E0BE);
  static const Color primaryContainer = Color(0xFFD7C4A3);

  // Secondary Colors
  static const Color secondaryBrown = Color(0xFF795437);
  static const Color secondaryLight = Color(0xFFEFBC98);
  static const Color secondaryContainer = Color(0xFFB48767);

  // Tertiary Colors
  static const Color tertiaryBrown = Color(0xFF705B44);
  static const Color tertiaryLight = Color(0xFFDFC3A7);
  static const Color tertiaryContainer = Color(0xFFC2A88D);

  // Surface Colors
  static const Color surfaceLight = Color(0xFFFEF8F5);
  static const Color surfaceDark = Color(0xFF151312);
  static const Color surfaceVariant = Color(0xFF211F1E);
  static const Color surfaceContainer = Color(0xFFE7E2D8);
  static const Color surfaceContainerDark = Color(0xFF49473F);

  // Background Colors
  static const Color backgroundLight = Color(0xFFFEF8F4);
  static const Color backgroundDark = Color(0xFF151311);
  static const Color backgroundDialog = Color(0xFFFDF5EB);

  // Text Colors
  static const Color textPrimary = Color(0xFF1D1B1A);
  static const Color textPrimaryDark = Color(0xFFE7E1DE);
  static const Color textSecondary = Color(0xFF49473F);
  static const Color textSecondaryDark = Color(0xFFCAC6BC);
  static const Color textTertiary = Color(0xFF7A776F);
  static const Color textTertiaryDark = Color(0xFF949088);
  static const Color textTitle = Color(0xFF3E2C1C);
  static const Color textTitleDark = Color(0xFFE7E1DD);

  // Border Colors
  static const Color borderLight = Color(0xFFCAC6BC);
  static const Color borderDark = Color(0xFF49473F);
  static const Color borderVariant = Color(0xFF7A776F);
  static const Color borderVariantDark = Color(0xFF949088);

  // Accent Colors
  static const Color accentLight = Color(0xFF3A2F17);
  static const Color accentDark = Color(0xFF32302E);
  static const Color accentVariant = Color(0xFF5E5136);

  // Utility Colors
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color transparent = Colors.transparent;

  // Shadow Colors
  static const Color shadowLight = Colors.black12;
  static const Color shadowMedium = Colors.black26;
  static const Color shadowDark = Colors.black54;

  // Overlay Colors
  static const Color overlayPrimary = Color(0x1F6B5D42);
  static const Color overlaySecondary = Color(0x1FF4E0BE);

  // Vintage Info - Soluk mavi
  static const Color info = Color(0xFF5B9BD5);
  static const Color infoLight = Color(0xFF8BB6E8);
  static const Color infoDark = Color(0xFF3F6FA7);

  // Vintage Alert - Hardal sarısı
  static const Color alert = Color(0xFFD4A574);
  static const Color alertLight = Color(0xFFE6C2A6);
  static const Color alertDark = Color(0xFFB8956B);

  // Vintage Success - Zeytin yeşili
  static const Color success = Color(0xFF8FBC8F);
  static const Color successLight = Color(0xFFA8D3A8);
  static const Color successDark = Color(0xFF6B8E6B);

  // Vintage Error - Bordo kırmızı
  static const Color error = Color(0xFFB85450);
  static const Color errorLight = Color(0xFFD4807D);
  static const Color errorDark = Color(0xFF8B3A37);
}
