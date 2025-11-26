import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FuturisticTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: Color(0xFF00E0FF),
      scaffoldBackgroundColor: Color(0xFF0A0F14),
      cardColor: Color(0xFF0F1720),
      colorScheme: ColorScheme.dark(
        primary: Color(0xFF00E0FF),
        secondary: Color(0xFFFFB300),
      ),
      textTheme: TextTheme(
        headline1: GoogleFonts.exo2(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
        headline6: GoogleFonts.poppins(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
        bodyText1: GoogleFonts.inter(color: Colors.white70),
        bodyText2: GoogleFonts.inter(color: Colors.white54),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          primary: Color(0xFF00E0FF),
          onPrimary: Colors.black,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
          elevation: 10,
        ),
      ),
    );
  }
}
