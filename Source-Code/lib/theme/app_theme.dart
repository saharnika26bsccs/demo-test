import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static const Color sunnyYellow = Color(0xFFFFD166);
  static const Color coralPink = Color(0xFFFF6B8B);
  static const Color mintTeal = Color(0xFF06D6A0);
  static const Color skyBlue = Color(0xFF4CC9F0);
  static const Color berryPurple = Color(0xFF8338EC);
  static const Color warmCream = Color(0xFFFFFAF2);
  static const Color deepNavy = Color(0xFF1A1F36);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: coralPink,
          primary: coralPink,
          secondary: mintTeal,
          tertiary: sunnyYellow,
          surface: Colors.white,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: warmCream,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          foregroundColor: deepNavy,
        ),
        cardTheme: const CardThemeData(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(24)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(color: Color(0xFFF0E6DC), width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(color: coralPink, width: 2),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: coralPink,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
        ),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: coralPink,
          primary: coralPink,
          secondary: mintTeal,
          tertiary: sunnyYellow,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF141728),
        cardTheme: const CardThemeData(
          elevation: 0,
          color: Color(0xFF1F243D),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(24)),
          ),
        ),
      );
}
