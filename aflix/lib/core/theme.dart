import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Aksen utama Biru Elektrik/Cyan agar berbeda dari Netflix (Merah)
  static const Color accentColor = Color(0xFF00E5FF);
  // static const Color accentColor = Color(0xFF0052FF); // Alternatif Biru Elektrik

  static const Color backgroundColor = Color(0xFF0A0A0A); // Hitam Pekat
  static const Color surfaceColor = Color(0xFF1C1C1E); // Abu-abu gelap untuk card
  static const Color textPrimaryColor = Colors.white;
  static const Color textSecondaryColor = Colors.grey;

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: accentColor,
      scaffoldBackgroundColor: backgroundColor,
      cardColor: surfaceColor,
      canvasColor: backgroundColor,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      colorScheme: const ColorScheme.dark(
        primary: accentColor,
        secondary: accentColor,
        surface: surfaceColor,
        background: backgroundColor,
      ),
      textTheme: GoogleFonts.interTextTheme(
        ThemeData.dark().textTheme.copyWith(
              displayLarge: const TextStyle(color: textPrimaryColor, fontWeight: FontWeight.bold),
              displayMedium: const TextStyle(color: textPrimaryColor, fontWeight: FontWeight.bold),
              bodyLarge: const TextStyle(color: textPrimaryColor),
              bodyMedium: const TextStyle(color: textPrimaryColor),
              bodySmall: const TextStyle(color: textSecondaryColor),
            ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accentColor,
          foregroundColor: Colors.black, // Teks pada tombol biru/cyan menjadi hitam
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: accentColor,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Color(0xFF121212),
        selectedItemColor: accentColor,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
    );
  }
}
