import 'package:flutter/material.dart';

extension AppColorExt on BuildContext {
  //
  Brightness get brightness => Theme.of(this).brightness;
  //
  Color get primaryColor => Theme.of(this).colorScheme.primary;
  //
  Color get secondaryColor => Theme.of(this).colorScheme.secondary;
  //
  Color get tertiaryColor => Theme.of(this).colorScheme.tertiary;
  //
  Color get surfaceColor => Theme.of(this).colorScheme.surface;
  //
  Color get onSurfaceColor => Theme.of(this).colorScheme.onSurface;
  //
  Color get errorColor => Theme.of(this).colorScheme.error;
  //
  Color get onErrorColor => Theme.of(this).colorScheme.onError;
  //
  Color get background => Theme.of(this).colorScheme.background;
  //
  Color get onBackground => Theme.of(this).colorScheme.onBackground;
  //
  Color get onPrimary => Theme.of(this).colorScheme.onPrimary;
  //
  Color get onSecondary => Theme.of(this).colorScheme.onSecondary;
  //
  Color get onTertiary => Theme.of(this).colorScheme.onTertiary;
  //
  Color get onError => Theme.of(this).colorScheme.onError;
  //
  Color get onErrorContainer => Theme.of(this).colorScheme.onErrorContainer;
  //
  Color get onSurfaceVariant => Theme.of(this).colorScheme.onSurfaceVariant;
  //
  Color get transparent => Colors.transparent;
  //
}
