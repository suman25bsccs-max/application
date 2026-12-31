import 'package:material_ui/material_ui.dart';

abstract final class LeakAlertTheme {
  static const primaryBlue = Color(0xFF1D4ED8);
  static const accentBlue = Color(0xFF3B82F6);
  static const surfaceLight = Color(0xFFF8FAFC);
  static const cardWhite = Color(0xFFFFFFFF);
  static const borderLight = Color(0xFFE2E8F0);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryBlue,
          primary: primaryBlue,
          secondary: accentBlue,
          surface: cardWhite,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: surfaceLight,
        cardTheme: CardThemeData(
          color: cardWhite,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: borderLight),
          ),
        ),
        dividerTheme: const DividerThemeData(color: borderLight, thickness: 1),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryBlue,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      );
}
