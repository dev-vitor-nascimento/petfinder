import 'package:flutter/material.dart';
import 'package:petfinder/core/theme/app_radius.dart';
import 'package:petfinder/core/theme/app_spacing.dart';

/// Exposes the spacing scale via `Theme.of(context).extension<AppSpacingTheme>()`.
@immutable
class AppSpacingTheme extends ThemeExtension<AppSpacingTheme> {
  const AppSpacingTheme({
    required this.s2,
    required this.s4,
    required this.s8,
    required this.s12,
    required this.s16,
    required this.s24,
    required this.s32,
    required this.s48,
  });

  const AppSpacingTheme.standard()
    : s2 = AppSpacing.s2,
      s4 = AppSpacing.s4,
      s8 = AppSpacing.s8,
      s12 = AppSpacing.s12,
      s16 = AppSpacing.s16,
      s24 = AppSpacing.s24,
      s32 = AppSpacing.s32,
      s48 = AppSpacing.s48;

  final double s2;
  final double s4;
  final double s8;
  final double s12;
  final double s16;
  final double s24;
  final double s32;
  final double s48;

  @override
  AppSpacingTheme copyWith({
    double? s2,
    double? s4,
    double? s8,
    double? s12,
    double? s16,
    double? s24,
    double? s32,
    double? s48,
  }) {
    return AppSpacingTheme(
      s2: s2 ?? this.s2,
      s4: s4 ?? this.s4,
      s8: s8 ?? this.s8,
      s12: s12 ?? this.s12,
      s16: s16 ?? this.s16,
      s24: s24 ?? this.s24,
      s32: s32 ?? this.s32,
      s48: s48 ?? this.s48,
    );
  }

  @override
  AppSpacingTheme lerp(ThemeExtension<AppSpacingTheme>? other, double t) {
    if (other is! AppSpacingTheme) return this;
    return AppSpacingTheme(
      s2: _lerpDouble(s2, other.s2, t),
      s4: _lerpDouble(s4, other.s4, t),
      s8: _lerpDouble(s8, other.s8, t),
      s12: _lerpDouble(s12, other.s12, t),
      s16: _lerpDouble(s16, other.s16, t),
      s24: _lerpDouble(s24, other.s24, t),
      s32: _lerpDouble(s32, other.s32, t),
      s48: _lerpDouble(s48, other.s48, t),
    );
  }
}

/// Exposes the radius scale via `Theme.of(context).extension<AppRadiusTheme>()`.
@immutable
class AppRadiusTheme extends ThemeExtension<AppRadiusTheme> {
  const AppRadiusTheme({
    required this.none,
    required this.r4,
    required this.r8,
    required this.r12,
    required this.r16,
    required this.r28,
    required this.full,
  });

  const AppRadiusTheme.standard()
    : none = AppRadius.none,
      r4 = AppRadius.r4,
      r8 = AppRadius.r8,
      r12 = AppRadius.r12,
      r16 = AppRadius.r16,
      r28 = AppRadius.r28,
      full = AppRadius.full;

  final double none;
  final double r4;
  final double r8;
  final double r12;
  final double r16;
  final double r28;
  final double full;

  @override
  AppRadiusTheme copyWith({
    double? none,
    double? r4,
    double? r8,
    double? r12,
    double? r16,
    double? r28,
    double? full,
  }) {
    return AppRadiusTheme(
      none: none ?? this.none,
      r4: r4 ?? this.r4,
      r8: r8 ?? this.r8,
      r12: r12 ?? this.r12,
      r16: r16 ?? this.r16,
      r28: r28 ?? this.r28,
      full: full ?? this.full,
    );
  }

  @override
  AppRadiusTheme lerp(ThemeExtension<AppRadiusTheme>? other, double t) {
    if (other is! AppRadiusTheme) return this;
    return AppRadiusTheme(
      none: _lerpDouble(none, other.none, t),
      r4: _lerpDouble(r4, other.r4, t),
      r8: _lerpDouble(r8, other.r8, t),
      r12: _lerpDouble(r12, other.r12, t),
      r16: _lerpDouble(r16, other.r16, t),
      r28: _lerpDouble(r28, other.r28, t),
      full: _lerpDouble(full, other.full, t),
    );
  }
}

double _lerpDouble(double a, double b, double t) => a + (b - a) * t;
