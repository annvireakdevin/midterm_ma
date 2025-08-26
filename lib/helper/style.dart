import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';

class AppStyle {
  // Colors
  static const Color brown = Color(0xFF6B4B33); // Login accent (photo1)
  static const Color blue = Color(0xFF2F44D0);  // Register accent (photo2)
  static const Color fill = Color(0xFFF5F7FB);
  static const Color border = Color(0xFFE3E8F2);
  static final Color lightBlue = HexColor("#86C5D8");

  // Layout
  static const double maxContentWidth = 520; // great on Pixel 9 Pro XL
  static const double radius = 14;

  // Gentle scaler
  static double s(BuildContext c, double base) {
    final w = MediaQuery.of(c).size.width;
    final scale = (w / 390).clamp(0.9, 1.22);
    return base * scale;
  }

  static OutlineInputBorder _outline(Color c) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(radius),
    borderSide: BorderSide(color: c),
  );

  static InputDecorationTheme inputTheme(BuildContext c, {Color? focus}) {
    return InputDecorationTheme(
      filled: true,
      fillColor: fill,
      contentPadding: EdgeInsets.symmetric(
        horizontal: s(c, 16),
        vertical: s(c, 18),
      ),
      border: _outline(border),
      enabledBorder: _outline(border),
      focusedBorder: _outline(focus ?? brown),
    );
  }

  /// Base theme for a given accent color.
  static ThemeData themed(BuildContext c, {required Color accent}) {
    final base = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: accent),
      useMaterial3: true,
      scaffoldBackgroundColor: Colors.white,
    );
    return base.copyWith(
      inputDecorationTheme: inputTheme(c, focus: accent),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: Colors.white,
          elevation: 2,
          minimumSize: const Size.fromHeight(56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
          ),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
