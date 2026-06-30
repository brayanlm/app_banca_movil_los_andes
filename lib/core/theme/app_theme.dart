import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class AppTheme {
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      secondary: AppColors.azul,
      error: AppColors.error,
      surface: AppColors.surface,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: AppColors.background,
    textTheme: _baseTextTheme(),
    appBarTheme: _appBarTheme(),
    cardTheme: _cardTheme(),
    elevatedButtonTheme: _buttonTheme(),
    inputDecorationTheme: _inputTheme(),
    navigationBarTheme: _navBarTheme(),
    dividerTheme: _dividerTheme(),
    bottomSheetTheme: const BottomSheetThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
    dialogTheme: _dialogTheme(),
    chipTheme: _chipTheme(),
    listTileTheme: _listTileTheme(),
    floatingActionButtonTheme: _fabTheme(),
    popupMenuTheme: _popupMenuTheme(),
    progressIndicatorTheme: _progressIndicatorTheme(),
    scrollbarTheme: _scrollbarTheme(),
  );

  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.celeste,
      secondary: AppColors.azul,
      error: AppColors.error,
      surface: const Color(0xFF1E293B),
      brightness: Brightness.dark,
    ),
    scaffoldBackgroundColor: const Color(0xFF0F172A),
    textTheme: _baseTextThemeDark(),
    appBarTheme: _appBarThemeDark(),
    cardTheme: _cardThemeDark(),
    elevatedButtonTheme: _buttonTheme(),
    inputDecorationTheme: _inputThemeDark(),
    navigationBarTheme: _navBarThemeDark(),
    dividerTheme: _dividerThemeDark(),
    bottomSheetTheme: const BottomSheetThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
    dialogTheme: _dialogTheme(),
    chipTheme: _chipThemeDark(),
    listTileTheme: _listTileThemeDark(),
    floatingActionButtonTheme: _fabTheme(),
    popupMenuTheme: _popupMenuThemeDark(),
    progressIndicatorTheme: _progressIndicatorTheme(),
    scrollbarTheme: _scrollbarTheme(),
  );

  static TextTheme _baseTextTheme() => GoogleFonts.poppinsTextTheme().copyWith(
    headlineLarge: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
    headlineMedium: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
    titleLarge: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
    titleMedium: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.textPrimary),
    titleSmall: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
    bodyLarge: GoogleFonts.poppins(fontSize: 16, color: AppColors.textPrimary),
    bodyMedium: GoogleFonts.poppins(fontSize: 14, color: AppColors.textSecondary),
    bodySmall: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary),
    labelLarge: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white),
    labelSmall: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w500, color: AppColors.textSecondary),
  );

  static TextTheme _baseTextThemeDark() => GoogleFonts.poppinsTextTheme().copyWith(
    headlineLarge: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.w700, color: Colors.white),
    headlineMedium: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w600, color: Colors.white),
    titleLarge: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white),
    titleMedium: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.white),
    titleSmall: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white),
    bodyLarge: GoogleFonts.poppins(fontSize: 16, color: Colors.white),
    bodyMedium: GoogleFonts.poppins(fontSize: 14, color: const Color(0xFF94A3B8)),
    bodySmall: GoogleFonts.poppins(fontSize: 12, color: const Color(0xFF94A3B8)),
    labelLarge: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.celeste),
    labelSmall: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w500, color: const Color(0xFF94A3B8)),
  );

  static AppBarTheme _appBarTheme() => AppBarTheme(
    centerTitle: true, elevation: 0, scrolledUnderElevation: 0,
    backgroundColor: Colors.white, foregroundColor: AppColors.textPrimary,
    titleTextStyle: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
  );

  static AppBarTheme _appBarThemeDark() => AppBarTheme(
    centerTitle: true, elevation: 0, scrolledUnderElevation: 0,
    backgroundColor: const Color(0xFF1E293B), foregroundColor: Colors.white,
    titleTextStyle: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white),
  );

  static CardThemeData _cardTheme() => CardThemeData(
    elevation: 0,
    shadowColor: Colors.black.withValues(alpha: 0.08),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    margin: EdgeInsets.zero, clipBehavior: Clip.antiAlias,
    color: Colors.white,
    surfaceTintColor: Colors.transparent,
  );

  static CardThemeData _cardThemeDark() => CardThemeData(
    elevation: 0,
    shadowColor: Colors.black.withValues(alpha: 0.3),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    margin: EdgeInsets.zero, clipBehavior: Clip.antiAlias,
    color: const Color(0xFF1E293B),
    surfaceTintColor: Colors.transparent,
  );

  static ElevatedButtonThemeData _buttonTheme() => ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary, foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 0,
      textStyle: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
    ),
  );

  static InputDecorationTheme _inputTheme() => InputDecorationTheme(
    filled: true, fillColor: const Color(0xFFF1F5F9),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.primary, width: 1.5)),
    errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.error, width: 1)),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    labelStyle: GoogleFonts.poppins(fontSize: 14, color: AppColors.textSecondary),
    hintStyle: GoogleFonts.poppins(fontSize: 14, color: AppColors.textTertiary),
  );

  static InputDecorationTheme _inputThemeDark() => InputDecorationTheme(
    filled: true, fillColor: const Color(0xFF1E293B),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.celeste, width: 1.5)),
    errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.error, width: 1)),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    labelStyle: GoogleFonts.poppins(fontSize: 14, color: const Color(0xFF94A3B8)),
    hintStyle: GoogleFonts.poppins(fontSize: 14, color: const Color(0xFF64748B)),
  );

  static NavigationBarThemeData _navBarTheme() => NavigationBarThemeData(
    backgroundColor: Colors.white,
    indicatorColor: AppColors.celeste.withValues(alpha: 0.10),
    surfaceTintColor: Colors.transparent,
    labelTextStyle: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.primary);
      }
      return GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.textSecondary);
    }),
    iconTheme: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const IconThemeData(color: AppColors.primary, size: 26);
      }
      return const IconThemeData(color: AppColors.textSecondary, size: 24);
    }),
  );

  static NavigationBarThemeData _navBarThemeDark() => NavigationBarThemeData(
    backgroundColor: const Color(0xFF1E293B).withValues(alpha: 0.95),
    indicatorColor: AppColors.celeste.withValues(alpha: 0.15),
    surfaceTintColor: Colors.transparent,
    labelTextStyle: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.celeste);
      }
      return GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w400, color: const Color(0xFF94A3B8));
    }),
    iconTheme: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const IconThemeData(color: AppColors.celeste, size: 26);
      }
      return const IconThemeData(color: Color(0xFF94A3B8), size: 24);
    }),
  );

  static DividerThemeData _dividerTheme() => const DividerThemeData(
    color: AppColors.divider, thickness: 0.5, space: 0,
  );

  static DividerThemeData _dividerThemeDark() => DividerThemeData(
    color: Colors.white.withValues(alpha: 0.06), thickness: 0.5, space: 0,
  );

  static DialogThemeData _dialogTheme() => DialogThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    titleTextStyle: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
    contentTextStyle: GoogleFonts.poppins(fontSize: 14, color: AppColors.textSecondary),
  );

  static ChipThemeData _chipTheme() => ChipThemeData(
    backgroundColor: AppColors.primary.withValues(alpha: 0.08),
    labelStyle: GoogleFonts.poppins(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.w600),
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    side: BorderSide.none,
  );

  static ChipThemeData _chipThemeDark() => ChipThemeData(
    backgroundColor: AppColors.celeste.withValues(alpha: 0.15),
    labelStyle: GoogleFonts.poppins(fontSize: 12, color: AppColors.celeste, fontWeight: FontWeight.w600),
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    side: BorderSide.none,
  );

  static ListTileThemeData _listTileTheme() => ListTileThemeData(
    titleTextStyle: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.textPrimary),
    subtitleTextStyle: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    tileColor: Colors.white,
    iconColor: AppColors.primary,
  );

  static ListTileThemeData _listTileThemeDark() => ListTileThemeData(
    titleTextStyle: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w500, color: Colors.white),
    subtitleTextStyle: GoogleFonts.poppins(fontSize: 13, color: Color(0xFF94A3B8)),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    tileColor: Color(0xFF1E293B),
    iconColor: AppColors.celeste,
  );

  static FloatingActionButtonThemeData _fabTheme() => FloatingActionButtonThemeData(
    backgroundColor: AppColors.primary,
    foregroundColor: Colors.white,
    elevation: 4,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  );

  static PopupMenuThemeData _popupMenuTheme() => PopupMenuThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    elevation: 4,
    color: Colors.white,
  );

  static PopupMenuThemeData _popupMenuThemeDark() => PopupMenuThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    elevation: 4,
    color: Color(0xFF1E293B),
  );

  static ProgressIndicatorThemeData _progressIndicatorTheme() => ProgressIndicatorThemeData(
    color: AppColors.primary,
    linearTrackColor: AppColors.divider,
    circularTrackColor: AppColors.divider,
  );

  static ScrollbarThemeData _scrollbarTheme() => ScrollbarThemeData(
    thumbColor: WidgetStateProperty.all(AppColors.textTertiary),
    thickness: WidgetStateProperty.all(4),
    radius: const Radius.circular(8),
  );
}
