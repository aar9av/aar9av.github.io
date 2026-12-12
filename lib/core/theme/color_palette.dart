import 'package:flutter/material.dart';

/// Core color tokens and theme extension for the portfolio design system.
class ColorPalette {
  ColorPalette._();

  // Dark Engineering Palette (Default)
  static const Color darkPrimaryBg = Color(0xFF0B1120);
  static const Color darkSecondaryBg = Color(0xFF111827);
  static const Color darkCardBg = Color(0xFF172033);
  static const Color darkCardHoverBg = Color(0xFF1E293B);
  static const Color darkBorder = Color(0xFF243047);
  static const Color darkBorderSubtle = Color(0xFF1C263B);
  static const Color darkTextPrimary = Color(0xFFF8FAFC);
  static const Color darkTextSecondary = Color(0xFF94A3B8);
  static const Color darkTextMuted = Color(0xFF64748B);

  // Light Engineering Palette (Optional Theme Switch)
  static const Color lightPrimaryBg = Color(0xFFF8FAFC);
  static const Color lightSecondaryBg = Color(0xFFF1F5F9);
  static const Color lightCardBg = Color(0xFFFFFFFF);
  static const Color lightCardHoverBg = Color(0xFFF8FAFC);
  static const Color lightBorder = Color(0xFFE2E8F0);
  static const Color lightBorderSubtle = Color(0xFFEBF0F5);
  static const Color lightTextPrimary = Color(0xFF0F172A);
  static const Color lightTextSecondary = Color(0xFF475569);
  static const Color lightTextMuted = Color(0xFF64748B);

  // Shared Accents
  static const Color emerald = Color(0xFF10B981);
  static const Color emeraldSoft = Color(0xFF34D399);
  static const Color emeraldDark = Color(0xFF059669);
  static const Color azureBlue = Color(0xFF0078D4);
  static const Color azureSoft = Color(0xFF38BDF8);
  static const Color amberSoft = Color(0xFFF59E0B);
}

@immutable
class PortfolioColors extends ThemeExtension<PortfolioColors> {
  const PortfolioColors({
    required this.primaryBg,
    required this.secondaryBg,
    required this.cardBg,
    required this.cardHoverBg,
    required this.border,
    required this.borderSubtle,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.accent,
    required this.accentSoft,
    required this.gridLine,
    required this.navGlassBg,
  });

  final Color primaryBg;
  final Color secondaryBg;
  final Color cardBg;
  final Color cardHoverBg;
  final Color border;
  final Color borderSubtle;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color accent;
  final Color accentSoft;
  final Color gridLine;
  final Color navGlassBg;

  static const PortfolioColors dark = PortfolioColors(
    primaryBg: ColorPalette.darkPrimaryBg,
    secondaryBg: ColorPalette.darkSecondaryBg,
    cardBg: ColorPalette.darkCardBg,
    cardHoverBg: ColorPalette.darkCardHoverBg,
    border: ColorPalette.darkBorder,
    borderSubtle: ColorPalette.darkBorderSubtle,
    textPrimary: ColorPalette.darkTextPrimary,
    textSecondary: ColorPalette.darkTextSecondary,
    textMuted: ColorPalette.darkTextMuted,
    accent: ColorPalette.emerald,
    accentSoft: ColorPalette.emeraldSoft,
    gridLine: Color(0xFF182236),
    navGlassBg: Color(0xE60B1120),
  );

  static const PortfolioColors light = PortfolioColors(
    primaryBg: ColorPalette.lightPrimaryBg,
    secondaryBg: ColorPalette.lightSecondaryBg,
    cardBg: ColorPalette.lightCardBg,
    cardHoverBg: ColorPalette.lightCardHoverBg,
    border: ColorPalette.lightBorder,
    borderSubtle: ColorPalette.lightBorderSubtle,
    textPrimary: ColorPalette.lightTextPrimary,
    textSecondary: ColorPalette.lightTextSecondary,
    textMuted: ColorPalette.lightTextMuted,
    accent: ColorPalette.emeraldDark,
    accentSoft: ColorPalette.emerald,
    gridLine: Color(0xFFE5ECF4),
    navGlassBg: Color(0xEBF8FAFC),
  );

  @override
  PortfolioColors copyWith({
    Color? primaryBg,
    Color? secondaryBg,
    Color? cardBg,
    Color? cardHoverBg,
    Color? border,
    Color? borderSubtle,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? accent,
    Color? accentSoft,
    Color? gridLine,
    Color? navGlassBg,
  }) {
    return PortfolioColors(
      primaryBg: primaryBg ?? this.primaryBg,
      secondaryBg: secondaryBg ?? this.secondaryBg,
      cardBg: cardBg ?? this.cardBg,
      cardHoverBg: cardHoverBg ?? this.cardHoverBg,
      border: border ?? this.border,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      accent: accent ?? this.accent,
      accentSoft: accentSoft ?? this.accentSoft,
      gridLine: gridLine ?? this.gridLine,
      navGlassBg: navGlassBg ?? this.navGlassBg,
    );
  }

  @override
  PortfolioColors lerp(covariant ThemeExtension<PortfolioColors>? other, double t) {
    if (other is! PortfolioColors) return this;
    return PortfolioColors(
      primaryBg: Color.lerp(primaryBg, other.primaryBg, t)!,
      secondaryBg: Color.lerp(secondaryBg, other.secondaryBg, t)!,
      cardBg: Color.lerp(cardBg, other.cardBg, t)!,
      cardHoverBg: Color.lerp(cardHoverBg, other.cardHoverBg, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      gridLine: Color.lerp(gridLine, other.gridLine, t)!,
      navGlassBg: Color.lerp(navGlassBg, other.navGlassBg, t)!,
    );
  }
}

extension PortfolioColorsContext on BuildContext {
  PortfolioColors get portfolioColors =>
      Theme.of(this).extension<PortfolioColors>() ?? PortfolioColors.dark;
}
