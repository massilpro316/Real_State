import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

abstract class AppTheme {
  // ─────────────────────────────────────────
  //  Brand Colors
  // ─────────────────────────────────────────
  static const Color _seedColor = Color(0xFF4335DC);

  // Primary
  static const Color _lightPrimary = Color(0xFF4335DC);
  static const Color _lightOnPrimary = Color(0xFFFFFFFF);
  static const Color _lightPrimaryContainer = Color(0xFFE5E1FF);
  static const Color _lightOnPrimaryContainer = Color(0xFF1600A4);

  static const Color _darkPrimary = Color(0xFFC4BFFF);
  static const Color _darkOnPrimary = Color(0xFF1E00B2);
  static const Color _darkPrimaryContainer = Color(0xFF2E1FC8);
  static const Color _darkOnPrimaryContainer = Color(0xFFE5E1FF);

  // Secondary
  static const Color _lightSecondary = Color(0xFF5D5C72);
  static const Color _lightOnSecondary = Color(0xFFFFFFFF);
  static const Color _lightSecondaryContainer = Color(0xFFE2E0F9);
  static const Color _lightOnSecondaryContainer = Color(0xFF1A1A30);

  static const Color _darkSecondary = Color(0xFFC6C4DD);
  static const Color _darkOnSecondary = Color(0xFF2E2D42);
  static const Color _darkSecondaryContainer = Color(0xFF454459);
  static const Color _darkOnSecondaryContainer = Color(0xFFE2E0F9);

  // Tertiary
  static const Color _lightTertiary = Color(0xFF7A4E7E);
  static const Color _lightOnTertiary = Color(0xFFFFFFFF);
  static const Color _lightTertiaryContainer = Color(0xFFFFD6FE);
  static const Color _lightOnTertiaryContainer = Color(0xFF300835);

  static const Color _darkTertiary = Color(0xFFE9B4EC);
  static const Color _darkOnTertiary = Color(0xFF47204B);
  static const Color _darkTertiaryContainer = Color(0xFF603664);
  static const Color _darkOnTertiaryContainer = Color(0xFFFFD6FE);

  // Error
  static const Color _lightError = Color(0xFFB3261E);
  static const Color _lightOnError = Color(0xFFFFFFFF);
  static const Color _lightErrorContainer = Color(0xFFF9DEDC);
  static const Color _lightOnErrorContainer = Color(0xFF410E0B);

  static const Color _darkError = Color(0xFFCF6679);
  static const Color _darkOnError = Color(0xFF641929);
  static const Color _darkErrorContainer = Color(0xFF8C2D3F);
  static const Color _darkOnErrorContainer = Color(0xFFF9DEDC);

  // Light Surfaces
  static const Color _lightSurface = Color(0xFFFFFBFF);
  static const Color _lightOnSurface = Color(0xFF1C1B1E);
  static const Color _lightSurfaceVariant = Color(0xFFE5E0EC);
  static const Color _lightOnSurfaceVariant = Color(0xFF48454E);
  static const Color _lightSurfaceDim = Color(0xFFDDD8E4);
  static const Color _lightSurfaceBright = Color(0xFFFFFBFF);
  static const Color _lightSurfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color _lightSurfaceContainerLow = Color(0xFFF7F2FA);
  static const Color _lightSurfaceContainer = Color(0xFFF1ECF4);
  static const Color _lightSurfaceContainerHigh = Color(0xFFEBE6EE);
  static const Color _lightSurfaceContainerHighest = Color(0xFFE5E0E8);

  // Dark Surfaces (Material dark #121212 vibe)
  static const Color _darkSurface = Color(0xFF121212);
  static const Color _darkOnSurface = Color(0xFFE5E0E8);
  static const Color _darkSurfaceVariant = Color(0xFF48454E);
  static const Color _darkOnSurfaceVariant = Color(0xFFC9C4D0);
  static const Color _darkSurfaceDim = Color(0xFF121212);
  static const Color _darkSurfaceBright = Color(0xFF383540);
  static const Color _darkSurfaceContainerLowest = Color(0xFF0D0D0D);
  static const Color _darkSurfaceContainerLow = Color(0xFF1A1A1A);
  static const Color _darkSurfaceContainer = Color(0xFF1E1E1E);
  static const Color _darkSurfaceContainerHigh = Color(0xFF252525);
  static const Color _darkSurfaceContainerHighest = Color(0xFF2E2E2E);

  // Outline
  static const Color _lightOutline = Color(0xFF79757F);
  static const Color _lightOutlineVariant = Color(0xFFCAC4D0);
  static const Color _darkOutline = Color(0xFF948F99);
  static const Color _darkOutlineVariant = Color(0xFF48454E);

  // Inverse
  static const Color _lightInverseSurface = Color(0xFF313033);
  static const Color _lightOnInverseSurface = Color(0xFFF4EFF7);
  static const Color _lightInversePrimary = Color(0xFFC4BFFF);
  static const Color _darkInverseSurface = Color(0xFFE5E0E8);
  static const Color _darkOnInverseSurface = Color(0xFF313033);
  static const Color _darkInversePrimary = Color(0xFF4335DC);

  // Scrim & Shadow
  static const Color _scrim = Color(0xFF000000);
  static const Color _shadow = Color(0xFF000000);

  // ─────────────────────────────────────────
  //  Color Schemes
  // ─────────────────────────────────────────
  static ColorScheme get _lightColorScheme => const ColorScheme(
    brightness: Brightness.light,
    // Primary
    primary: _lightPrimary,
    onPrimary: _lightOnPrimary,
    primaryContainer: _lightPrimaryContainer,
    onPrimaryContainer: _lightOnPrimaryContainer,
    // Secondary
    secondary: _lightSecondary,
    onSecondary: _lightOnSecondary,
    secondaryContainer: _lightSecondaryContainer,
    onSecondaryContainer: _lightOnSecondaryContainer,
    // Tertiary
    tertiary: _lightTertiary,
    onTertiary: _lightOnTertiary,
    tertiaryContainer: _lightTertiaryContainer,
    onTertiaryContainer: _lightOnTertiaryContainer,
    // Error
    error: _lightError,
    onError: _lightOnError,
    errorContainer: _lightErrorContainer,
    onErrorContainer: _lightOnErrorContainer,
    // Surface
    surface: _lightSurface,
    onSurface: _lightOnSurface,
    surfaceVariant: _lightSurfaceVariant,
    onSurfaceVariant: _lightOnSurfaceVariant,
    surfaceDim: _lightSurfaceDim,
    surfaceBright: _lightSurfaceBright,
    surfaceContainerLowest: _lightSurfaceContainerLowest,
    surfaceContainerLow: _lightSurfaceContainerLow,
    surfaceContainer: _lightSurfaceContainer,
    surfaceContainerHigh: _lightSurfaceContainerHigh,
    surfaceContainerHighest: _lightSurfaceContainerHighest,
    // Outline
    outline: _lightOutline,
    outlineVariant: _lightOutlineVariant,
    // Inverse
    inverseSurface: _lightInverseSurface,
    onInverseSurface: _lightOnInverseSurface,
    inversePrimary: _lightInversePrimary,
    // Scrim & Shadow
    scrim: _scrim,
    shadow: _shadow,
  );

  static ColorScheme get _darkColorScheme => const ColorScheme(
    brightness: Brightness.dark,
    // Primary
    primary: _darkPrimary,
    onPrimary: _darkOnPrimary,
    primaryContainer: _darkPrimaryContainer,
    onPrimaryContainer: _darkOnPrimaryContainer,
    // Secondary
    secondary: _darkSecondary,
    onSecondary: _darkOnSecondary,
    secondaryContainer: _darkSecondaryContainer,
    onSecondaryContainer: _darkOnSecondaryContainer,
    // Tertiary
    tertiary: _darkTertiary,
    onTertiary: _darkOnTertiary,
    tertiaryContainer: _darkTertiaryContainer,
    onTertiaryContainer: _darkOnTertiaryContainer,
    // Error
    error: _darkError,
    onError: _darkOnError,
    errorContainer: _darkErrorContainer,
    onErrorContainer: _darkOnErrorContainer,
    // Surface
    surface: _darkSurface,
    onSurface: _darkOnSurface,
    onSurfaceVariant: _darkOnSurfaceVariant,
    surfaceDim: _darkSurfaceDim,
    surfaceBright: _darkSurfaceBright,
    surfaceContainerLowest: _darkSurfaceContainerLowest,
    surfaceContainerLow: _darkSurfaceContainerLow,
    surfaceContainer: _darkSurfaceContainer,
    surfaceContainerHigh: _darkSurfaceContainerHigh,
    surfaceContainerHighest: _darkSurfaceContainerHighest,
    // Outline
    outline: _darkOutline,
    outlineVariant: _darkOutlineVariant,
    // Inverse
    inverseSurface: _darkInverseSurface,
    onInverseSurface: _darkOnInverseSurface,
    inversePrimary: _darkInversePrimary,
    // Scrim & Shadow
    scrim: _scrim,
    shadow: _shadow,
  );

  // ─────────────────────────────────────────
  //  Typography
  // ─────────────────────────────────────────
  static TextTheme _buildTextTheme(Color color) => TextTheme(
    // Display — Montserrat
    displayLarge: GoogleFonts.montserrat(
      fontSize: 57.sp,
      color: color,
      fontWeight: FontWeight.w400,
    ),
    displayMedium: GoogleFonts.montserrat(
      fontSize: 45.sp,
      color: color,
      fontWeight: FontWeight.w400,
    ),
    displaySmall: GoogleFonts.montserrat(
      fontSize: 36.sp,
      color: color,
      fontWeight: FontWeight.w400,
    ),
    // Headline — Montserrat
    headlineLarge: GoogleFonts.montserrat(
      fontSize: 32.sp,
      color: color,
      fontWeight: FontWeight.w600,
    ),
    headlineMedium: GoogleFonts.montserrat(
      fontSize: 28.sp,
      color: color,
      fontWeight: FontWeight.w600,
    ),
    headlineSmall: GoogleFonts.montserrat(
      fontSize: 24.sp,
      color: color,
      fontWeight: FontWeight.w600,
    ),
    // Title — Montserrat
    titleLarge: GoogleFonts.montserrat(
      fontSize: 22.sp,
      color: color,
      fontWeight: FontWeight.w500,
    ),
    titleMedium: GoogleFonts.montserrat(
      fontSize: 16.sp,
      color: color,
      fontWeight: FontWeight.w500,
    ),
    titleSmall: GoogleFonts.montserrat(
      fontSize: 14.sp,
      color: color,
      fontWeight: FontWeight.w500,
    ),
    // Body — Inter
    bodyLarge: GoogleFonts.inter(
      fontSize: 16.sp,
      color: color,
      fontWeight: FontWeight.w400,
    ),
    bodyMedium: GoogleFonts.inter(
      fontSize: 14.sp,
      color: color,
      fontWeight: FontWeight.w400,
    ),
    bodySmall: GoogleFonts.inter(
      fontSize: 12.sp,
      color: color,
      fontWeight: FontWeight.w400,
    ),
    // Label — Inter
    labelLarge: GoogleFonts.inter(
      fontSize: 14.sp,
      color: color,
      fontWeight: FontWeight.w500,
    ),
    labelMedium: GoogleFonts.inter(
      fontSize: 12.sp,
      color: color,
      fontWeight: FontWeight.w500,
    ),
    labelSmall: GoogleFonts.inter(
      fontSize: 10.sp,
      color: color,
      fontWeight: FontWeight.w500,
    ),
  );

  // ─────────────────────────────────────────
  //  Light Theme
  // ─────────────────────────────────────────
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme: _lightColorScheme,
    textTheme: _buildTextTheme(_lightOnSurface),

    // AppBar
    appBarTheme: AppBarTheme(
      backgroundColor: _lightSurface,
      foregroundColor: _lightOnSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      titleTextStyle: TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.w600,
        color: _lightOnSurface,
      ),
      iconTheme: const IconThemeData(color: _lightOnSurface),
      actionsIconTheme: const IconThemeData(color: _lightOnSurface),
    ),

    // ElevatedButton
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _lightPrimary,
        foregroundColor: _lightOnPrimary,
        disabledBackgroundColor: _lightOnSurface.withOpacity(0.12),
        disabledForegroundColor: _lightOnSurface.withOpacity(0.38),
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        minimumSize: Size(double.infinity, 52.h),
        textStyle: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
      ),
    ),

    // FilledButton
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: _lightPrimary,
        foregroundColor: _lightOnPrimary,
        disabledBackgroundColor: _lightOnSurface.withOpacity(0.12),
        disabledForegroundColor: _lightOnSurface.withOpacity(0.38),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        minimumSize: Size(double.infinity, 52.h),
        textStyle: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
      ),
    ),

    // OutlinedButton
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: _lightPrimary,
        disabledForegroundColor: _lightOnSurface.withOpacity(0.38),
        side: const BorderSide(color: _lightOutline),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        minimumSize: Size(double.infinity, 52.h),
        textStyle: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
      ),
    ),

    // TextButton
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: _lightPrimary,
        disabledForegroundColor: _lightOnSurface.withOpacity(0.38),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        textStyle: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
      ),
    ),

    // IconButton
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        foregroundColor: _lightOnSurfaceVariant,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
    ),

    // FAB
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: _lightPrimaryContainer,
      foregroundColor: _lightOnPrimaryContainer,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
    ),

    // Card
    cardTheme: CardThemeData(
      color: _lightSurfaceContainerLow,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shadowColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      margin: EdgeInsets.zero,
    ),

    // Dialog
    dialogTheme: DialogThemeData(
      backgroundColor: _lightSurfaceContainerHigh,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28.r)),
      titleTextStyle: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
        color: _lightOnSurface,
      ),
      contentTextStyle: TextStyle(
        fontSize: 14.sp,
        color: _lightOnSurfaceVariant,
      ),
    ),

    // BottomSheet
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: _lightSurfaceContainerLow,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
      ),
    ),

    // InputDecoration
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: _lightSurfaceContainerHighest,
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: const BorderSide(color: _lightPrimary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: const BorderSide(color: _lightError, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: const BorderSide(color: _lightError, width: 2),
      ),
      hintStyle: TextStyle(fontSize: 14.sp, color: _lightOnSurfaceVariant),
      labelStyle: TextStyle(fontSize: 14.sp, color: _lightOnSurfaceVariant),
      errorStyle: TextStyle(fontSize: 12.sp, color: _lightError),
      prefixIconColor: _lightOnSurfaceVariant,
      suffixIconColor: _lightOnSurfaceVariant,
    ),

    // Checkbox
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return _lightPrimary;
        return Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(_lightOnPrimary),
      side: const BorderSide(color: _lightOutline, width: 2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.r)),
    ),

    // Radio
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return _lightPrimary;
        return _lightOutline;
      }),
    ),

    // Switch
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return _lightOnPrimary;
        return _lightOutline;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return _lightPrimary;
        return _lightSurfaceVariant;
      }),
    ),

    // Slider
    sliderTheme: SliderThemeData(
      activeTrackColor: _lightPrimary,
      inactiveTrackColor: _lightSurfaceVariant,
      thumbColor: _lightPrimary,
      overlayColor: _lightPrimary.withOpacity(0.12),
      valueIndicatorColor: _lightPrimary,
      valueIndicatorTextStyle: TextStyle(
        fontSize: 12.sp,
        color: _lightOnPrimary,
      ),
    ),

    // Chip
    chipTheme: ChipThemeData(
      backgroundColor: _lightSurfaceContainerLow,
      selectedColor: _lightPrimaryContainer,
      disabledColor: _lightSurfaceVariant,
      labelStyle: TextStyle(fontSize: 14.sp, color: _lightOnSurface),
      secondaryLabelStyle: TextStyle(
        fontSize: 14.sp,
        color: _lightOnPrimaryContainer,
      ),
      side: const BorderSide(color: _lightOutlineVariant),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      elevation: 0,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
    ),

    // ListTile
    listTileTheme: ListTileThemeData(
      tileColor: Colors.transparent,
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      titleTextStyle: TextStyle(
        fontSize: 16.sp,
        color: _lightOnSurface,
        fontWeight: FontWeight.w500,
      ),
      subtitleTextStyle: TextStyle(
        fontSize: 14.sp,
        color: _lightOnSurfaceVariant,
      ),
      leadingAndTrailingTextStyle: TextStyle(
        fontSize: 12.sp,
        color: _lightOnSurfaceVariant,
      ),
      iconColor: _lightOnSurfaceVariant,
    ),

    // NavigationBar
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: _lightSurfaceContainer,
      indicatorColor: _lightPrimaryContainer,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      height: 72.h,
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
            color: _lightOnSurface,
          );
        }
        return TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w400,
          color: _lightOnSurfaceVariant,
        );
      }),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(color: _lightOnPrimaryContainer);
        }
        return const IconThemeData(color: _lightOnSurfaceVariant);
      }),
    ),

    // NavigationRail
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: _lightSurfaceContainer,
      indicatorColor: _lightPrimaryContainer,
      elevation: 0,
      selectedIconTheme: const IconThemeData(color: _lightOnPrimaryContainer),
      unselectedIconTheme: const IconThemeData(color: _lightOnSurfaceVariant),
      selectedLabelTextStyle: TextStyle(
        fontSize: 12.sp,
        color: _lightOnSurface,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelTextStyle: TextStyle(
        fontSize: 12.sp,
        color: _lightOnSurfaceVariant,
      ),
    ),

    // TabBar
    tabBarTheme: TabBarThemeData(
      labelColor: _lightPrimary,
      unselectedLabelColor: _lightOnSurfaceVariant,
      indicatorColor: _lightPrimary,
      dividerColor: _lightOutlineVariant,
      labelStyle: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
      unselectedLabelStyle: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
      ),
      indicatorSize: TabBarIndicatorSize.tab,
    ),

    // ProgressIndicator
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: _lightPrimary,
      linearTrackColor: _lightSurfaceVariant,
      circularTrackColor: _lightSurfaceVariant,
    ),

    // SnackBar
    snackBarTheme: SnackBarThemeData(
      backgroundColor: _lightInverseSurface,
      contentTextStyle: TextStyle(
        fontSize: 14.sp,
        color: _lightOnInverseSurface,
      ),
      actionTextColor: _lightInversePrimary,
      elevation: 0,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
    ),

    // Tooltip
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: _lightInverseSurface,
        borderRadius: BorderRadius.circular(8.r),
      ),
      textStyle: TextStyle(fontSize: 12.sp, color: _lightOnInverseSurface),
    ),

    // Divider
    dividerTheme: const DividerThemeData(
      color: _lightOutlineVariant,
      thickness: 1,
      space: 1,
    ),

    // Scrollbar
    scrollbarTheme: ScrollbarThemeData(
      thumbColor: WidgetStateProperty.all(_lightOutlineVariant),
      radius: Radius.circular(8.r),
      thickness: WidgetStateProperty.all(4.w),
    ),

    // Badge
    badgeTheme: BadgeThemeData(
      backgroundColor: _lightPrimaryContainer,
      textColor: _lightOnError,
      textStyle: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.w600),
    ),

    // Popup Menu
    popupMenuTheme: PopupMenuThemeData(
      color: _lightSurfaceContainerHigh,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      textStyle: TextStyle(fontSize: 14.sp, color: _lightOnSurface),
    ),

    // Date Picker
    datePickerTheme: DatePickerThemeData(
      backgroundColor: _lightSurfaceContainerHigh,
      headerBackgroundColor: _lightPrimary,
      headerForegroundColor: _lightOnPrimary,
      dayForegroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return _lightOnPrimary;
        return _lightOnSurface;
      }),
      dayBackgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return _lightPrimary;
        return Colors.transparent;
      }),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28.r)),
    ),

    // Time Picker
    timePickerTheme: TimePickerThemeData(
      backgroundColor: _lightSurfaceContainerHigh,
      hourMinuteColor: _lightSurfaceContainerHighest,
      hourMinuteTextColor: _lightOnSurface,
      dialBackgroundColor: _lightSurfaceContainerHighest,
      dialHandColor: _lightPrimary,

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28.r)),
    ),

    // DataTable
    dataTableTheme: DataTableThemeData(
      headingTextStyle: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
        color: _lightOnSurface,
      ),
      dataTextStyle: TextStyle(fontSize: 14.sp, color: _lightOnSurface),
      headingRowColor: WidgetStateProperty.all(_lightSurfaceContainerLow),
      dataRowColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected))
          return _lightPrimaryContainer.withOpacity(0.3);
        return Colors.transparent;
      }),
      dividerThickness: 1,
      horizontalMargin: 16.w,
      columnSpacing: 24.w,
    ),

    // Drawer
    drawerTheme: DrawerThemeData(
      backgroundColor: _lightSurfaceContainerLow,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(28.r)),
      ),
    ),

    // ExpansionTile
    expansionTileTheme: ExpansionTileThemeData(
      backgroundColor: Colors.transparent,
      collapsedBackgroundColor: Colors.transparent,
      iconColor: _lightPrimary,
      collapsedIconColor: _lightOnSurfaceVariant,
      textColor: _lightPrimary,
      collapsedTextColor: _lightOnSurface,
      tilePadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      childrenPadding: EdgeInsets.only(bottom: 8.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
    ),

    // SearchBar
    searchBarTheme: SearchBarThemeData(
      backgroundColor: WidgetStateProperty.all(_lightSurfaceContainerHighest),
      elevation: WidgetStateProperty.all(0),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(28.r)),
      ),
      textStyle: WidgetStateProperty.all(
        TextStyle(fontSize: 16.sp, color: _lightOnSurface),
      ),
      hintStyle: WidgetStateProperty.all(
        TextStyle(fontSize: 16.sp, color: _lightOnSurfaceVariant),
      ),
    ),

    // Icon
    iconTheme: const IconThemeData(color: _lightOnSurfaceVariant, size: 24),

    // Splash / Ripple
    splashFactory: InkRipple.splashFactory,
  );

  // ─────────────────────────────────────────
  //  Dark Theme
  // ─────────────────────────────────────────
  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    colorScheme: _darkColorScheme,
    textTheme: _buildTextTheme(_darkOnSurface),

    // AppBar
    appBarTheme: AppBarTheme(
      backgroundColor: _darkSurface,
      foregroundColor: _darkOnSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      titleTextStyle: TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.w600,
        color: _darkOnSurface,
      ),
      iconTheme: const IconThemeData(color: _darkOnSurface),
      actionsIconTheme: const IconThemeData(color: _darkOnSurface),
    ),

    // ElevatedButton
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _darkPrimary,
        foregroundColor: _darkOnPrimary,
        disabledBackgroundColor: _darkOnSurface.withOpacity(0.12),
        disabledForegroundColor: _darkOnSurface.withOpacity(0.38),
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        minimumSize: Size(double.infinity, 52.h),
        textStyle: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
      ),
    ),

    // FilledButton
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: _darkPrimary,
        foregroundColor: _darkOnPrimary,
        disabledBackgroundColor: _darkOnSurface.withOpacity(0.12),
        disabledForegroundColor: _darkOnSurface.withOpacity(0.38),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        minimumSize: Size(double.infinity, 52.h),
        textStyle: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
      ),
    ),

    // OutlinedButton
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: _darkPrimary,
        disabledForegroundColor: _darkOnSurface.withOpacity(0.38),
        side: const BorderSide(color: _darkOutline),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        minimumSize: Size(double.infinity, 52.h),
        textStyle: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
      ),
    ),

    // TextButton
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: _darkPrimary,
        disabledForegroundColor: _darkOnSurface.withOpacity(0.38),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        textStyle: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
      ),
    ),

    // IconButton
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        foregroundColor: _darkOnSurfaceVariant,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
    ),

    // FAB
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: _darkPrimaryContainer,
      foregroundColor: _darkOnPrimaryContainer,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
    ),

    // Card
    cardTheme: CardThemeData(
      color: _darkSurfaceContainerLow,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shadowColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      margin: EdgeInsets.zero,
    ),

    // Dialog
    dialogTheme: DialogThemeData(
      backgroundColor: _darkSurfaceContainerHigh,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28.r)),
      titleTextStyle: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
        color: _darkOnSurface,
      ),
      contentTextStyle: TextStyle(
        fontSize: 14.sp,
        color: _darkOnSurfaceVariant,
      ),
    ),

    // BottomSheet
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: _darkSurfaceContainerLow,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
      ),
    ),

    // InputDecoration
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: _darkSurfaceContainerHighest,
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: const BorderSide(color: _darkPrimary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: const BorderSide(color: _darkError, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: const BorderSide(color: _darkError, width: 2),
      ),
      hintStyle: TextStyle(fontSize: 14.sp, color: _darkOnSurfaceVariant),
      labelStyle: TextStyle(fontSize: 14.sp, color: _darkOnSurfaceVariant),
      errorStyle: TextStyle(fontSize: 12.sp, color: _darkError),
      prefixIconColor: _darkOnSurfaceVariant,
      suffixIconColor: _darkOnSurfaceVariant,
    ),

    // Checkbox
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return _darkPrimary;
        return Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(_darkOnPrimary),
      side: const BorderSide(color: _darkOutline, width: 2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.r)),
    ),

    // Radio
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return _darkPrimary;
        return _darkOutline;
      }),
    ),

    // Switch
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return _darkOnPrimary;
        return _darkOutline;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return _darkPrimary;
        return _darkSurfaceVariant;
      }),
    ),

    // Slider
    sliderTheme: SliderThemeData(
      activeTrackColor: _darkPrimary,
      inactiveTrackColor: _darkSurfaceVariant,
      thumbColor: _darkPrimary,
      overlayColor: _darkPrimary.withOpacity(0.12),
      valueIndicatorColor: _darkPrimary,
      valueIndicatorTextStyle: TextStyle(
        fontSize: 12.sp,
        color: _darkOnPrimary,
      ),
    ),

    // Chip
    chipTheme: ChipThemeData(
      backgroundColor: _darkSurfaceContainerLow,
      selectedColor: _darkPrimaryContainer,
      disabledColor: _darkSurfaceVariant,
      labelStyle: TextStyle(fontSize: 14.sp, color: _darkOnSurface),
      secondaryLabelStyle: TextStyle(
        fontSize: 14.sp,
        color: _darkOnPrimaryContainer,
      ),
      side: const BorderSide(color: _darkOutlineVariant),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      elevation: 0,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
    ),

    // ListTile
    listTileTheme: ListTileThemeData(
      tileColor: Colors.transparent,
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      titleTextStyle: TextStyle(
        fontSize: 16.sp,
        color: _darkOnSurface,
        fontWeight: FontWeight.w500,
      ),
      subtitleTextStyle: TextStyle(
        fontSize: 14.sp,
        color: _darkOnSurfaceVariant,
      ),
      leadingAndTrailingTextStyle: TextStyle(
        fontSize: 12.sp,
        color: _darkOnSurfaceVariant,
      ),
      iconColor: _darkOnSurfaceVariant,
    ),

    // NavigationBar
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: _darkSurfaceContainer,
      indicatorColor: _darkPrimaryContainer,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      height: 72.h,
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
            color: _darkOnSurface,
          );
        }
        return TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w400,
          color: _darkOnSurfaceVariant,
        );
      }),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(color: _darkOnPrimaryContainer);
        }
        return const IconThemeData(color: _darkOnSurfaceVariant);
      }),
    ),

    // NavigationRail
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: _darkSurfaceContainer,
      indicatorColor: _darkPrimaryContainer,
      elevation: 0,
      selectedIconTheme: const IconThemeData(color: _darkOnPrimaryContainer),
      unselectedIconTheme: const IconThemeData(color: _darkOnSurfaceVariant),
      selectedLabelTextStyle: TextStyle(
        fontSize: 12.sp,
        color: _darkOnSurface,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelTextStyle: TextStyle(
        fontSize: 12.sp,
        color: _darkOnSurfaceVariant,
      ),
    ),

    // TabBar
    tabBarTheme: TabBarThemeData(
      labelColor: _darkPrimary,
      unselectedLabelColor: _darkOnSurfaceVariant,
      indicatorColor: _darkPrimary,
      dividerColor: _darkOutlineVariant,
      labelStyle: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600),
      unselectedLabelStyle: TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w400,
      ),
      indicatorSize: TabBarIndicatorSize.tab,
    ),

    // ProgressIndicator
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: _darkPrimary,
      linearTrackColor: _darkSurfaceVariant,
      circularTrackColor: _darkSurfaceVariant,
    ),

    // SnackBar
    snackBarTheme: SnackBarThemeData(
      backgroundColor: _darkInverseSurface,
      contentTextStyle: TextStyle(
        fontSize: 14.sp,
        color: _darkOnInverseSurface,
      ),
      actionTextColor: _darkInversePrimary,
      elevation: 0,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
    ),

    // Tooltip
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: _darkInverseSurface,
        borderRadius: BorderRadius.circular(8.r),
      ),
      textStyle: TextStyle(fontSize: 12.sp, color: _darkOnInverseSurface),
    ),

    // Divider
    dividerTheme: const DividerThemeData(
      color: _darkOutlineVariant,
      thickness: 1,
      space: 1,
    ),

    // Scrollbar
    scrollbarTheme: ScrollbarThemeData(
      thumbColor: WidgetStateProperty.all(_darkOutlineVariant),
      radius: Radius.circular(8.r),
      thickness: WidgetStateProperty.all(4.w),
    ),

    // Badge
    badgeTheme: BadgeThemeData(
      backgroundColor: _darkError,
      textColor: _darkOnError,
      textStyle: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.w600),
    ),

    // Popup Menu
    popupMenuTheme: PopupMenuThemeData(
      color: _darkSurfaceContainerHigh,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      textStyle: TextStyle(fontSize: 14.sp, color: _darkOnSurface),
    ),

    // Date Picker
    datePickerTheme: DatePickerThemeData(
      backgroundColor: _darkSurfaceContainerHigh,
      headerBackgroundColor: _darkPrimary,
      headerForegroundColor: _darkOnPrimary,
      dayForegroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return _darkOnPrimary;
        return _darkOnSurface;
      }),
      dayBackgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return _darkPrimary;
        return Colors.transparent;
      }),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28.r)),
    ),

    // Time Picker
    timePickerTheme: TimePickerThemeData(
      backgroundColor: _darkSurfaceContainerHigh,
      hourMinuteColor: _darkSurfaceContainerHighest,
      hourMinuteTextColor: _darkOnSurface,
      dialBackgroundColor: _darkSurfaceContainerHighest,
      dialHandColor: _darkPrimary,
      // dialTextColor: WidgetStateProperty.resolveWith((states) {
      //   if (states.contains(WidgetState.selected)) return _darkOnPrimary;
      //   return _darkOnSurface;
      // }),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28.r)),
    ),

    // DataTable
    dataTableTheme: DataTableThemeData(
      headingTextStyle: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
        color: _darkOnSurface,
      ),
      dataTextStyle: TextStyle(fontSize: 14.sp, color: _darkOnSurface),
      headingRowColor: WidgetStateProperty.all(_darkSurfaceContainerLow),
      dataRowColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected))
          return _darkPrimaryContainer.withOpacity(0.3);
        return Colors.transparent;
      }),
      dividerThickness: 1,
      horizontalMargin: 16.w,
      columnSpacing: 24.w,
    ),

    // Drawer
    drawerTheme: DrawerThemeData(
      backgroundColor: _darkSurfaceContainerLow,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(28.r)),
      ),
    ),

    // ExpansionTile
    expansionTileTheme: ExpansionTileThemeData(
      backgroundColor: Colors.transparent,
      collapsedBackgroundColor: Colors.transparent,
      iconColor: _darkPrimary,
      collapsedIconColor: _darkOnSurfaceVariant,
      textColor: _darkPrimary,
      collapsedTextColor: _darkOnSurface,
      tilePadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      childrenPadding: EdgeInsets.only(bottom: 8.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
    ),

    // SearchBar
    searchBarTheme: SearchBarThemeData(
      backgroundColor: WidgetStateProperty.all(_darkSurfaceContainerHighest),
      elevation: WidgetStateProperty.all(0),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(28.r)),
      ),
      textStyle: WidgetStateProperty.all(
        TextStyle(fontSize: 16.sp, color: _darkOnSurface),
      ),
      hintStyle: WidgetStateProperty.all(
        TextStyle(fontSize: 16.sp, color: _darkOnSurfaceVariant),
      ),
    ),

    // Icon
    iconTheme: const IconThemeData(color: _darkOnSurfaceVariant, size: 24),

    // Splash / Ripple
    splashFactory: InkRipple.splashFactory,
  );
}

// Riverpod Provider to manage ThemeMode (Light/Dark/System)
final themeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);
