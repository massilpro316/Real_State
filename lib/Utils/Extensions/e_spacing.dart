import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// M3 Spacing System — 4dp Base Grid
/// All values are multiples of 4dp, adapted with ScreenUtil for device scaling.
///
/// Usage:
///   SizedBox(height: AppSpacing.md)
///   Padding(padding: EdgeInsets.all(AppSpacing.screenMargin))
///   gap16  →  SizedBox(width/height: AppSpacing.md)
abstract class AppSpacing {
  // ─── Base spacing values ───────────────────────────────────

  /// 4dp — Icon-to-label gap, tight internal insets
  static double get xs => 4.w;

  /// 8dp — Default internal component padding
  static double get sm => 8.w;

  /// 12dp — Medium internal padding
  static double get md12 => 12.w;

  /// 16dp — Screen edge margin, card internal padding
  static double get md => 16.w;

  /// 20dp — Medium component gap
  static double get md20 => 20.w;

  /// 24dp — Section spacing, dialog padding
  static double get lg => 24.w;

  /// 32dp — Large section gap
  static double get xl => 32.w;

  /// 48dp — Hero/visual breathing room
  static double get xxl => 48.w;

  // ─── Named aliases (intent-based) ─────────────────────────

  /// Screen horizontal margin — always 16dp each side
  static double get screenMargin => 16.w;

  /// Default card internal padding
  static double get cardPadding => 16.w;

  /// Gap between cards in a list
  static double get cardGap => 8.w;

  /// Icon to label gap
  static double get iconLabelGap => 8.w;

  /// Dialog internal padding
  static double get dialogPadding => 24.w;

  /// Section spacing between major content blocks
  static double get sectionGap => 24.w;

  /// Bottom sheet content top padding (from drag handle)
  static double get bottomSheetPadding => 24.w;

  // ─── Component heights ────────────────────────────────────

  /// Standard button height
  static double get buttonHeight => 40.h;

  /// FAB standard size
  static double get fabSize => 56.h;

  /// FAB small size
  static double get fabSizeSmall => 40.h;

  /// FAB large size
  static double get fabSizeLarge => 96.h;

  /// Top app bar height (small)
  static double get appBarHeight => 64.h;

  /// Bottom navigation bar total height (includes inset)
  static double get bottomNavHeight => 80.h;

  /// Minimum touch target for any interactive element
  static double get touchTarget => 48.h;

  /// One-line list item height
  static double get listItem1Line => 56.h;

  /// Two-line list item height
  static double get listItem2Line => 72.h;

  /// Three-line list item height
  static double get listItem3Line => 88.h;

  /// Text field height
  static double get textFieldHeight => 56.h;

  // ─── Shape / Corner radius ────────────────────────────────

  /// Extra Small corners — text field top corners, menus
  static double get radiusXS => 4.r;

  /// Small corners — chips, tooltips, snackbar
  static double get radiusSM => 8.r;

  /// Medium corners — cards, small FAB
  static double get radiusMD => 12.r;

  /// Large corners — standard FAB, nav drawer active item
  static double get radiusLG => 16.r;

  /// Extra Large corners — dialogs, bottom sheets, large FAB
  static double get radiusXL => 28.r;

  /// Full/pill — buttons, badges, avatars
  static double get radiusFull => 9999.r;

  // ─── EdgeInsets helpers ───────────────────────────────────

  /// Symmetric horizontal screen margin (16dp each side)
  static EdgeInsets get screenPadding =>
      EdgeInsets.symmetric(horizontal: screenMargin);

  /// Screen padding with vertical section spacing
  static EdgeInsets get pagePadding =>
      EdgeInsets.symmetric(horizontal: screenMargin, vertical: lg);

  /// Card internal padding (16dp all sides)
  static EdgeInsets get cardInsets => EdgeInsets.all(cardPadding);

  /// Dialog padding (24dp all sides)
  static EdgeInsets get dialogInsets => EdgeInsets.all(dialogPadding);

  // ─── SizedBox gap helpers ────────────────────────────────

  /// Vertical gap — 4dp
  static Widget get gapXS => SizedBox(height: xs);

  /// Vertical gap — 8dp
  static Widget get gapSM => SizedBox(height: sm);

  /// Vertical gap — 12dp
  static Widget get gap12 => SizedBox(height: md12);

  /// Vertical gap — 16dp
  static Widget get gapMD => SizedBox(height: md);

  /// Vertical gap — 24dp
  static Widget get gapLG => SizedBox(height: lg);

  /// Vertical gap — 32dp
  static Widget get gapXL => SizedBox(height: xl);

  /// Vertical gap — 48dp
  static Widget get gapXXL => SizedBox(height: xxl);

  /// Horizontal gap — 4dp
  static Widget get hGapXS => SizedBox(width: xs);

  /// Horizontal gap — 8dp
  static Widget get hGapSM => SizedBox(width: sm);

  /// Horizontal gap — 16dp
  static Widget get hGapMD => SizedBox(width: md);

  /// Horizontal gap — 24dp
  static Widget get hGapLG => SizedBox(width: lg);
}
