// colors.dart
//
// © 2026 Vertex Corporation
// ─────────────────────────────────────────────────────────────────────────────
// Central color tokens for the Ally design language.
//
// Ally's blue-and-white identity anchors the interface, while semantic colors
// communicate health-related state alongside an icon or label.

import 'package:flutter/material.dart';

/// Blue-tinted light surfaces for the Ally interface.
abstract final class VertexLightColors {
  static const Color background = Color(0xFFD9EBFA);
  static const Color surface = Color(0xFFEAF5FD);
  static const Color elevatedSurface = Color(0xFFEAF5FD);
  static const Color hoverSurface = Color(0xFFC7E2F7);
  static const Color textPrimary = Color(0xFF102A43);
  static const Color textSecondary = Color(0xFF284E6B);
  static const Color textMuted = Color(0xFF365D7A);
  static const Color border = Color(0xFFB2D3EB);
  static const Color borderStrong = Color(0xFF8FB9D8);
}

/// Deep blue dark surfaces with distinct elevation levels.
abstract final class VertexDarkColors {
  static const Color background = Color(0xFF10283D);
  static const Color surface = Color(0xFF173B56);
  static const Color elevatedSurface = Color(0xFF1E4969);
  static const Color hoverSurface = Color(0xFF285B7D);
  static const Color textPrimary = Color(0xFFEDEEEF);
  static const Color textSecondary = Color(0xFFC8E0F2);
  static const Color textMuted = Color(0xFFA4C5DD);
  static const Color border = Color(0xFF315875);
  static const Color borderStrong = Color(0xFF477899);
}

/// The supplied logo blue, paired with Vertex's dark ink for readable actions.
abstract final class AllyBrandColors {
  static const Color blue = Color(0xFF328EDB);
  static const Color actionInk = Color(0xFF0E1013);
  static const Color lightPrimary = blue;
  static const Color lightOnPrimary = actionInk;
  static const Color darkPrimary = blue;
  static const Color darkOnPrimary = actionInk;
}

/// Semantic status colors, shared by both themes and always distinguishable.
abstract final class AllySemanticColors {
  static const Color success = Color(0xFF3FB68B);
  static const Color warning = Color(0xFFD9A03F);
  static const Color error = Color(0xFFE5654E);
  static const Color info = AllyBrandColors.blue;
}

/// Logo-blue shades for health metrics; status colors remain semantic.
abstract final class AllyHealthColors {
  /// Heart rate.
  static const Color heartRateLight = Color(0xFF246FA8);
  static const Color heartRateDark = Color(0xFF7CB8E0);

  /// Sleep.
  static const Color sleepLight = Color(0xFF4B87B3);
  static const Color sleepDark = Color(0xFF91C4E4);

  /// Hydration.
  static const Color waterLight = AllyBrandColors.blue;
  static const Color waterDark = Color(0xFF65ACE2);

  /// Nutrition.
  static const Color nutritionLight = Color(0xFF397EAF);
  static const Color nutritionDark = Color(0xFF78B4D9);

  /// Exercise / activity.
  static const Color activityLight = Color(0xFF2A78B3);
  static const Color activityDark = Color(0xFF57A0D0);

  /// Steps / movement.
  static const Color stepsLight = Color(0xFF347CB4);
  static const Color stepsDark = Color(0xFF78B6E8);

  /// Weight.
  static const Color weightLight = Color(0xFF538EB5);
  static const Color weightDark = Color(0xFF8ABEE0);

  /// Ally AI.
  static const Color aiLight = Color(0xFF526F82);
  static const Color aiDark = Color(0xFFC0D8E6);
}

/// Convenience resolution of health accents for a brightness.
Color healthAccent(AllyHealthAccent accent, Brightness brightness) {
  final bool isDark = brightness == Brightness.dark;
  switch (accent) {
    case AllyHealthAccent.heartRate:
      return isDark
          ? AllyHealthColors.heartRateDark
          : AllyHealthColors.heartRateLight;
    case AllyHealthAccent.sleep:
      return isDark ? AllyHealthColors.sleepDark : AllyHealthColors.sleepLight;
    case AllyHealthAccent.water:
      return isDark ? AllyHealthColors.waterDark : AllyHealthColors.waterLight;
    case AllyHealthAccent.nutrition:
      return isDark
          ? AllyHealthColors.nutritionDark
          : AllyHealthColors.nutritionLight;
    case AllyHealthAccent.activity:
      return isDark
          ? AllyHealthColors.activityDark
          : AllyHealthColors.activityLight;
    case AllyHealthAccent.steps:
      return isDark ? AllyHealthColors.stepsDark : AllyHealthColors.stepsLight;
    case AllyHealthAccent.weight:
      return isDark
          ? AllyHealthColors.weightDark
          : AllyHealthColors.weightLight;
    case AllyHealthAccent.ai:
      return isDark ? AllyHealthColors.aiDark : AllyHealthColors.aiLight;
  }
}

enum AllyHealthAccent {
  heartRate,
  sleep,
  water,
  nutrition,
  activity,
  steps,
  weight,
  ai,
}

/// Mid-tone accents usable in `const` contexts (static widget trees, legacy
/// helpers that have no theme access). They are tuned to stay legible on both
/// Ally's light and dark surfaces.
abstract final class AllyUniversalAccents {
  static const Color exercise = Color(0xFF246FA8);
  static const Color rest = Color(0xFF5CA1D0);
  static const Color done = Color(0xFF3F8F6B);
  static const Color warn = Color(0xFFC08A3E);
  static const Color energy = Color(0xFF548FBB);
  static const Color info = AllyBrandColors.blue;
  static const Color danger = Color(0xFFE5654E);
  static const Color steps = Color(0xFF347CB4);
  static const Color sleep = Color(0xFF4B87B3);
  static const Color water = AllyBrandColors.blue;
  static const Color nutrition = Color(0xFF397EAF);
  static const Color weight = Color(0xFF538EB5);
}
