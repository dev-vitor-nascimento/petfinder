import 'package:flutter/material.dart';
import 'package:petfinder/core/theme/app_theme_extensions.dart';

/// Shortcuts for accessing theme tokens from the [BuildContext].
///
/// Everything is resolved via `Theme.of(context)`.
extension ThemeContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);

  ColorScheme get colors => Theme.of(this).colorScheme;

  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  TextTheme get textStyles => Theme.of(this).textTheme;

  AppSpacingTheme get spacing =>
      Theme.of(this).extension<AppSpacingTheme>() ??
      const AppSpacingTheme.standard();

  AppRadiusTheme get radius =>
      Theme.of(this).extension<AppRadiusTheme>() ??
      const AppRadiusTheme.standard();
}
