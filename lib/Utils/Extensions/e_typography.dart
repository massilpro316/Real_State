import 'package:flutter/material.dart';

/// M3 Typography Extensions on [BuildContext]
/// Directly exposes every TextTheme style from your app_theme — untouched.
/// Access via: context.displayLarge, context.bodyMedium, etc.
extension AppTypographyExtension on BuildContext {
  TextTheme get _tt => Theme.of(this).textTheme;

  // ─── Display ───────────────────────────────────────────────
  /// 57sp — Splash / hero screens only
  TextStyle? get displayLarge => _tt.displayLarge;

  /// 45sp — Large feature text
  TextStyle? get displayMedium => _tt.displayMedium;

  /// 36sp — Section hero text
  TextStyle? get displaySmall => _tt.displaySmall;

  // ─── Headline ──────────────────────────────────────────────
  /// 32sp — Screen titles
  TextStyle? get headlineLarge => _tt.headlineLarge;

  /// 28sp — Card titles, section headers
  TextStyle? get headlineMedium => _tt.headlineMedium;

  /// 24sp — Sub-section headers
  TextStyle? get headlineSmall => _tt.headlineSmall;

  // ─── Title ─────────────────────────────────────────────────
  /// 22sp — App bar title, dialog title
  TextStyle? get titleLarge => _tt.titleLarge;

  /// 16sp — List section headers, nav labels
  TextStyle? get titleMedium => _tt.titleMedium;

  /// 14sp — Chip text, tab labels
  TextStyle? get titleSmall => _tt.titleSmall;

  // ─── Body ──────────────────────────────────────────────────
  /// 16sp — Primary body text, descriptions
  TextStyle? get bodyLarge => _tt.bodyLarge;

  /// 14sp — Secondary body, list item text
  TextStyle? get bodyMedium => _tt.bodyMedium;

  /// 12sp — Captions, helper text, field labels
  TextStyle? get bodySmall => _tt.bodySmall;

  // ─── Label ─────────────────────────────────────────────────
  /// 14sp — Button text, prominent labels
  TextStyle? get labelLarge => _tt.labelLarge;

  /// 12sp — Badge text, chip labels
  TextStyle? get labelMedium => _tt.labelMedium;

  /// 11sp — Overlines, very small badges
  TextStyle? get labelSmall => _tt.labelSmall;
}
