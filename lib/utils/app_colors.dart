import 'package:flutter/material.dart';

/// Color palette extracted from the Odisha Paribar Portal reference design.
class AppColors {
  AppColors._();

  // Brand & Heritage Colors (Reference Login UI)
  static const Color primaryMaroon = Color(0xFF5A120E);
  static const Color primaryMaroonDark = Color(0xFF420B08);
  static const Color primaryCrimson = Color(0xFF9E1B16);
  static const Color saffronOrange = Color(0xFFE86512);
  static const Color saffronBright = Color(0xFFF58220);
  static const Color saffronTerracotta = Color(0xFFDC5C2F);
  static const Color saffronSoft = Color(0xFFEC9B6B);
  static const Color goldHighlight = Color(0xFFD68938);
  static const Color filigreeGold = Color(0xFFC98B4B);

  // Light Mode Surfaces & Backgrounds (Warm Ivory / Clean White Canvas)
  static const Color scaffoldBackground = Color(0xFFFDFBF7);
  static const Color creamSurface = Color(0xFFFAF3EA);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color softTintSurface = Color(0xFFFFF8F1);
  static const Color warmBorder = Color(0xFFE6C9AA);
  static const Color inputBorder = Color(0xFFE5DDD5);
  static const Color inputFill = Color(0xFFFFFFFF);

  // Dark Mode Surfaces
  static const Color darkScaffold = Color(0xFF1A0D0B);
  static const Color darkSurface = Color(0xFF261411);
  static const Color darkCard = Color(0xFF311B17);
  static const Color darkBorder = Color(0xFF4D2D27);

  // Typography Colors
  static const Color textPrimary = Color(0xFF3E1410);
  static const Color textSecondary = Color(0xFF6B534B);
  static const Color textMuted = Color(0xFF9A8A83);
  static const Color textOnDark = Color(0xFFFFFFFF);
  static const Color textOnDarkMuted = Color(0xFFEBD6CB);

  // Semantic Status Colors
  static const Color success = Color(0xFF1E8E54);
  static const Color successSurface = Color(0xFFE6F6EE);
  static const Color warning = Color(0xFFD97706);
  static const Color warningSurface = Color(0xFFFEF3C7);
  static const Color error = Color(0xFFC62828);
  static const Color errorSurface = Color(0xFFFDECEC);

  // Gradients matching the reference "LOGIN ->", active role tab, and "Odisha's" headline
  static const LinearGradient primaryButtonGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      Color(0xFFB11E17),
      Color(0xFFDF4D14),
      Color(0xFFEF7A14),
    ],
  );

  static const LinearGradient rolePillGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      Color(0xFF8C1914),
      Color(0xFFC65214),
    ],
  );

  static const LinearGradient headlineGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      Color(0xFFF58220),
      Color(0xFFDC4E15),
      Color(0xFF7D1510),
    ],
  );

  static const LinearGradient heritageHeaderGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      primaryMaroonDark,
      primaryMaroon,
      primaryCrimson,
    ],
  );
}
