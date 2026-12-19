import 'package:flutter/material.dart';

/// Colours taken from the PlayMate Figma file.
abstract final class AppColors {
  static const olive = Color(0xFF657A1D);
  static const oliveDark = Color(0xFF47541F);
  static const lime = Color(0xFFEEF0D2);
  static const cream = Color(0xFFF8F4EA);
  static const ink = Color(0xFF2E2B24);
  static const muted = Color(0xFF5A5546);
  static const border = Color(0xFFC9BFA3);
  static const orange = Color(0xFFC4531F);
  static const orangeButton = Color(0xD9C4531F);
  static const oliveButton = Color(0xD9657A1D);
  static const gold = Color(0xFFF2BC57);
  static const goldSoft = Color(0xFFFBEFCB);
  static const goldText = Color(0xFF3A3000);
  static const booked = Color(0xFFC8BDA0);
  static const headerTop = Color(0xFF2F3A14);
  static const headerMid = Color(0xFF5E7022);
}

ThemeData buildTheme(Locale locale) {
  final arabic = locale.languageCode == 'ar';
  return ThemeData(
    useMaterial3: true,
    fontFamily: arabic ? 'Cairo' : 'Inter',
    fontFamilyFallback: const ['Cairo', 'Inter'],
    scaffoldBackgroundColor: AppColors.cream,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.olive,
      primary: AppColors.olive,
      secondary: AppColors.orange,
      surface: AppColors.cream,
      onSurface: AppColors.ink,
    ),
    textTheme: const TextTheme(
      headlineMedium: TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
      titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
      titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      titleSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
      bodyMedium: TextStyle(fontSize: 14, letterSpacing: 0),
      bodySmall:
          TextStyle(fontSize: 12.5, letterSpacing: 0, color: AppColors.muted),
    ),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: AppColors.oliveDark,
      behavior: SnackBarBehavior.floating,
    ),
  );
}
