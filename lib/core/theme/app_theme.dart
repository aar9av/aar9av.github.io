import 'package:flutter/material.dart';
import 'color_palette.dart';
import 'typography.dart';

/// Application theme definitions for dark (default) and light modes.
class AppTheme {
  AppTheme._();

  static ThemeData get darkTheme => _buildTheme(
        brightness: Brightness.dark,
        colors: PortfolioColors.dark,
      );

  static ThemeData get lightTheme => _buildTheme(
        brightness: Brightness.light,
        colors: PortfolioColors.light,
      );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required PortfolioColors colors,
  }) {
    final textTheme = AppTypography.buildTextTheme(
      primaryText: colors.textPrimary,
      secondaryText: colors.textSecondary,
    );

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: colors.accent,
      onPrimary: Colors.white,
      secondary: colors.accentSoft,
      onSecondary: ColorPalette.darkPrimaryBg,
      error: const Color(0xFFEF4444),
      onError: Colors.white,
      surface: colors.cardBg,
      onSurface: colors.textPrimary,
      outline: colors.border,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.primaryBg,
      textTheme: textTheme,
      extensions: [colors],
      dividerColor: colors.border,
      cardTheme: CardTheme(
        color: colors.cardBg,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: colors.border),
        ),
      ),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStateProperty.all(colors.border),
        radius: const Radius.circular(8),
        thickness: WidgetStateProperty.all(6),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: colors.cardBg,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: colors.textPrimary,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: colors.accent.withOpacity(0.4)),
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
