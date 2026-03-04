import 'package:flutter/material.dart';

/// M3 Color Role Extensions on [BuildContext]
/// Exposes every Material 3 ColorScheme role as a named getter.
/// Access via: context.primary, context.onSurface, context.primaryFixed, etc.
extension AppColorsExtension on BuildContext {
  ColorScheme get _cs => Theme.of(this).colorScheme;

  // ─────────────────────────────────────────────────────────────
  // PRIMARY
  // ─────────────────────────────────────────────────────────────

  /// Key action buttons, FAB, active icons, selected nav indicator
  Color get primary => _cs.primary;

  /// Text/icons drawn ON a primary surface
  Color get onPrimary => _cs.onPrimary;

  /// Tonal buttons, selected chip bg, active nav item bg
  Color get primaryContainer => _cs.primaryContainer;

  /// Text/icons inside primaryContainer
  Color get onPrimaryContainer => _cs.onPrimaryContainer;

  /// Fixed primary — same in light and dark, for always-colored surfaces
  Color get primaryFixed => _cs.primaryFixed;

  /// Dimmer variant of primaryFixed — lower emphasis
  Color get primaryFixedDim => _cs.primaryFixedDim;

  /// Text/icons ON primaryFixed or primaryFixedDim
  Color get onPrimaryFixed => _cs.onPrimaryFixed;

  /// Lower-emphasis text/icons ON primaryFixed or primaryFixedDim
  Color get onPrimaryFixedVariant => _cs.onPrimaryFixedVariant;

  // ─────────────────────────────────────────────────────────────
  // SECONDARY
  // ─────────────────────────────────────────────────────────────

  /// Secondary/supporting actions, complementary accents
  Color get secondary => _cs.secondary;

  /// Text/icons drawn ON a secondary surface
  Color get onSecondary => _cs.onSecondary;

  /// Filter chips, tags, secondary selection backgrounds
  Color get secondaryContainer => _cs.secondaryContainer;

  /// Text/icons inside secondaryContainer
  Color get onSecondaryContainer => _cs.onSecondaryContainer;

  /// Fixed secondary — same in light and dark
  Color get secondaryFixed => _cs.secondaryFixed;

  /// Dimmer variant of secondaryFixed — lower emphasis
  Color get secondaryFixedDim => _cs.secondaryFixedDim;

  /// Text/icons ON secondaryFixed or secondaryFixedDim
  Color get onSecondaryFixed => _cs.onSecondaryFixed;

  /// Lower-emphasis text/icons ON secondaryFixed or secondaryFixedDim
  Color get onSecondaryFixedVariant => _cs.onSecondaryFixedVariant;

  // ─────────────────────────────────────────────────────────────
  // TERTIARY
  // ─────────────────────────────────────────────────────────────

  /// Decorative highlights, third-priority accents
  Color get tertiary => _cs.tertiary;

  /// Text/icons drawn ON a tertiary surface
  Color get onTertiary => _cs.onTertiary;

  /// Third-priority chip/badge backgrounds
  Color get tertiaryContainer => _cs.tertiaryContainer;

  /// Text/icons inside tertiaryContainer
  Color get onTertiaryContainer => _cs.onTertiaryContainer;

  /// Fixed tertiary — same in light and dark
  Color get tertiaryFixed => _cs.tertiaryFixed;

  /// Dimmer variant of tertiaryFixed — lower emphasis
  Color get tertiaryFixedDim => _cs.tertiaryFixedDim;

  /// Text/icons ON tertiaryFixed or tertiaryFixedDim
  Color get onTertiaryFixed => _cs.onTertiaryFixed;

  /// Lower-emphasis text/icons ON tertiaryFixed or tertiaryFixedDim
  Color get onTertiaryFixedVariant => _cs.onTertiaryFixedVariant;

  // ─────────────────────────────────────────────────────────────
  // SURFACE
  // ─────────────────────────────────────────────────────────────

  /// Default screen/page background
  Color get surface => _cs.surface;

  /// Dimmed overlay backgrounds, scrims behind modals
  Color get surfaceDim => _cs.surfaceDim;

  /// Modals, elevated bottom sheets
  Color get surfaceBright => _cs.surfaceBright;

  /// Sheets positioned beneath main content
  Color get surfaceContainerLowest => _cs.surfaceContainerLowest;

  /// Cards at rest, low-elevation surfaces
  Color get surfaceContainerLow => _cs.surfaceContainerLow;

  /// Default card containers, navigation rail background
  Color get surfaceContainer => _cs.surfaceContainer;

  /// Elevated cards, top app bar background
  Color get surfaceContainerHigh => _cs.surfaceContainerHigh;

  /// Chips, text fields, search bars
  Color get surfaceContainerHighest => _cs.surfaceContainerHighest;

  /// Primary body text, standard icons on any surface
  Color get onSurface => _cs.onSurface;

  /// Secondary text, placeholder text, inactive icons
  Color get onSurfaceVariant => _cs.onSurfaceVariant;

  /// Tint color blended into surface to express elevation level
  Color get surfaceTint => _cs.surfaceTint;

  // ─────────────────────────────────────────────────────────────
  // BACKGROUND  (M3: unified with surface in Flutter)
  // ─────────────────────────────────────────────────────────────

  /// App-level background behind all surfaces
  Color get background => _cs.surface;

  /// Text placed directly on background
  Color get onBackground => _cs.onSurface;

  // ─────────────────────────────────────────────────────────────
  // OUTLINE
  // ─────────────────────────────────────────────────────────────

  /// TextField borders, dividers, focus rings, active strokes
  Color get outline => _cs.outline;

  /// Subtle dividers, card strokes, inactive tab underlines
  Color get outlineVariant => _cs.outlineVariant;

  // ─────────────────────────────────────────────────────────────
  // ERROR
  // ─────────────────────────────────────────────────────────────

  /// Error state icons, destructive action highlights
  Color get error => _cs.error;

  /// Text/icons drawn ON an error surface
  Color get onError => _cs.onError;

  /// Error banner/chip/snackbar backgrounds
  Color get errorContainer => _cs.errorContainer;

  /// Text/icons inside errorContainer
  Color get onErrorContainer => _cs.onErrorContainer;

  // ─────────────────────────────────────────────────────────────
  // INVERSE & UTILITY
  // ─────────────────────────────────────────────────────────────

  /// Snackbar background
  Color get inverseSurface => _cs.inverseSurface;

  /// Text/icons inside snackbars
  Color get onInverseSurface => _cs.onInverseSurface;

  /// Tonal button inside inverse surfaces
  Color get inversePrimary => _cs.inversePrimary;

  /// Modal overlay — apply at 32% opacity
  Color get scrim => _cs.scrim;

  /// Drop shadow color for elevated components
  Color get shadow => _cs.shadow;
}
