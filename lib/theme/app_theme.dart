import 'package:flutter/material.dart';

/// ─────────────────────────────────────────
/// PHASE 1 — THEME
/// The Nordic Journal Design System
/// ─────────────────────────────────────────

class AppColors {
  // Core palette
  static const scaffoldBackground = Color(0xFFF9F7F2); // Warm Off-White/Paper
  static const primaryText       = Color(0xFF2D2926); // Charcoal/Deep Graphite
  static const secondaryText     = Color(0xFF8C847C); // Muted Taupe
  static const accent            = Color(0xFF2E4D3E); // Forest Green
  static const divider           = Color(0xFFE5E0D5); // Soft Beige
  static const searchBar         = Color(0xFFE5E0D5); // Same as divider
  static const white             = Color(0xFFFFFFFF);

  // Semantic
  static const fabBackground     = accent;
  static const navBackground     = scaffoldBackground;
  static const navSelected       = accent;
  static const navUnselected     = secondaryText;
}

class AppTextStyles {
  static const bodyBase = TextStyle(
    fontSize: 16,
    height: 1.65,
    color: AppColors.primaryText,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.1,
  );

  static const bodySmall = TextStyle(
    fontSize: 13,
    height: 1.5,
    color: AppColors.secondaryText,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.1,
  );

  static const captionMuted = TextStyle(
    fontSize: 12,
    height: 1.4,
    color: AppColors.secondaryText,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.2,
  );

  static const headerLarge = TextStyle(
    fontSize: 28,
    height: 1.2,
    color: AppColors.primaryText,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
  );

  static const headerMedium = TextStyle(
    fontSize: 20,
    height: 1.25,
    color: AppColors.primaryText,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
  );

  static const headerSmall = TextStyle(
    fontSize: 16,
    height: 1.35,
    color: AppColors.primaryText,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.2,
  );

  static const tabLabel = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.8,
  );

  static const appBarTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryText,
    letterSpacing: -0.3,
  );

  static const logoDisplay = TextStyle(
    fontSize: 36,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryText,
    letterSpacing: -1.0,
  );

  static const logoTagline = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.secondaryText,
    letterSpacing: 2.5,
  );
}

class AppTheme {
  static ThemeData get themeData {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.scaffoldBackground,
      colorScheme: const ColorScheme.light(
        surface: AppColors.scaffoldBackground,
        primary: AppColors.accent,
        onPrimary: AppColors.white,
        secondary: AppColors.secondaryText,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.scaffoldBackground,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: AppColors.primaryText),
        titleTextStyle: AppTextStyles.appBarTitle,
      ),
      tabBarTheme: const TabBarThemeData(
        labelColor: AppColors.accent,
        unselectedLabelColor: AppColors.secondaryText,
        indicatorColor: AppColors.accent,
        indicatorSize: TabBarIndicatorSize.label,
        labelStyle: AppTextStyles.tabLabel,
        unselectedLabelStyle: AppTextStyles.tabLabel,
        dividerColor: AppColors.divider,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.white,
        elevation: 0,
        shape: CircleBorder(),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: 1,
        space: 0,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.scaffoldBackground,
        selectedItemColor: AppColors.accent,
        unselectedItemColor: AppColors.secondaryText,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}
