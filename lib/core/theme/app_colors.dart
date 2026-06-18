import 'package:flutter/material.dart';

/// Petfinder color palette (Material 3 — source teal #006A6A).
///
/// For UI usage, prefer `Theme.of(context).colorScheme`.
/// These constants exist to build the [ColorScheme] in [AppTheme].
class AppColors {
  const AppColors._();

  // Absolute neutrals.
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);

  // ---------------------------------------------------------------------------
  // Light scheme
  // ---------------------------------------------------------------------------
  static const lightPrimary = Color(0xFF006A6A);
  static const lightOnPrimary = Color(0xFFFFFFFF);
  static const lightPrimaryContainer = Color(0xFF6FF6F6);
  static const lightOnPrimaryContainer = Color(0xFF002020);

  static const lightSecondary = Color(0xFF4A6363);
  static const lightOnSecondary = Color(0xFFFFFFFF);
  static const lightSecondaryContainer = Color(0xFFCCE8E7);
  static const lightOnSecondaryContainer = Color(0xFF051F1F);

  static const lightTertiary = Color(0xFF4B607C);
  static const lightOnTertiary = Color(0xFFFFFFFF);
  static const lightTertiaryContainer = Color(0xFFD3E4FF);
  static const lightOnTertiaryContainer = Color(0xFF041C35);

  static const lightError = Color(0xFFBA1A1A);
  static const lightOnError = Color(0xFFFFFFFF);
  static const lightErrorContainer = Color(0xFFFFDAD6);
  static const lightOnErrorContainer = Color(0xFF410002);

  static const lightSurface = Color(0xFFFAFDFC);
  static const lightOnSurface = Color(0xFF191C1C);
  static const lightSurfaceVariant = Color(0xFFDAE5E4);
  static const lightOnSurfaceVariant = Color(0xFF3F4948);

  static const lightOutline = Color(0xFF6F7979);
  static const lightOutlineVariant = Color(0xFFBEC9C8);

  static const lightInverseSurface = Color(0xFF2D3131);
  static const lightInverseOnSurface = Color(0xFFEFF1F0);
  static const lightInversePrimary = Color(0xFF4DD9D8);

  static const lightShadow = Color(0xFF000000);
  static const lightScrim = Color(0xFF000000);

  // ---------------------------------------------------------------------------
  // Dark scheme
  // ---------------------------------------------------------------------------
  static const darkPrimary = Color(0xFF4DD9D8);
  static const darkOnPrimary = Color(0xFF003737);
  static const darkPrimaryContainer = Color(0xFF004F4F);
  static const darkOnPrimaryContainer = Color(0xFF6FF6F6);

  static const darkSecondary = Color(0xFFB1CCCB);
  static const darkOnSecondary = Color(0xFF1B3534);
  static const darkSecondaryContainer = Color(0xFF324B4B);
  static const darkOnSecondaryContainer = Color(0xFFCCE8E7);

  static const darkTertiary = Color(0xFFB3C8E8);
  static const darkOnTertiary = Color(0xFF1C314B);
  static const darkTertiaryContainer = Color(0xFF334863);
  static const darkOnTertiaryContainer = Color(0xFFD3E4FF);

  static const darkError = Color(0xFFFFB4AB);
  static const darkOnError = Color(0xFF690005);
  static const darkErrorContainer = Color(0xFF93000A);
  static const darkOnErrorContainer = Color(0xFFFFDAD6);

  static const darkSurface = Color(0xFF191C1C);
  static const darkOnSurface = Color(0xFFE0E3E2);
  static const darkSurfaceVariant = Color(0xFF3F4948);
  static const darkOnSurfaceVariant = Color(0xFFBEC9C8);

  static const darkOutline = Color(0xFF889392);
  static const darkOutlineVariant = Color(0xFF3F4948);

  static const darkInverseSurface = Color(0xFFE0E3E2);
  static const darkInverseOnSurface = Color(0xFF2D3131);
  static const darkInversePrimary = Color(0xFF006A6A);

  static const darkShadow = Color(0xFF000000);
  static const darkScrim = Color(0xFF000000);
}
