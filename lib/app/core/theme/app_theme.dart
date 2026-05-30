import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  // Futuristic Cyber-Neon Palette
  static const Color primaryColor = Color(0xFF00F2FF); // Electric Cyan
  static const Color primaryLightColor = Color(0xFF70FFFF); // Hyper Cyan
  static const Color accentColor = Color(0xFFFF00E5);   // Neon Magenta
  static const Color secondaryAccent = Color(0xFF00FF41); // Hyper Lime
  
  static const Color darkBackgroundColor = Color(0xFF020408); // Near Black
  static const Color darkSurfaceColor = Color(0xFF0A0E17);    // Deep Tech Grey
  static const Color glassColor = Color(0x1AFFFFFF);          // Transparent Glass
  
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFB0B8C1);

  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: primaryColor,
    scaffoldBackgroundColor: darkBackgroundColor,
    cardColor: darkSurfaceColor,
    canvasColor: darkBackgroundColor,
    fontFamily: GoogleFonts.outfit().fontFamily,
    colorScheme: const ColorScheme.dark(
      primary: primaryColor,
      secondary: accentColor,
      surface: darkSurfaceColor,
      background: darkBackgroundColor,
      onPrimary: Colors.black,
      onSecondary: Colors.white,
      onSurface: textPrimary,
      onBackground: textSecondary,
      tertiary: secondaryAccent,
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.transparent,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: glassColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: Colors.white.withOpacity(0.1), width: 1),
      ),
    ),
    textTheme: TextTheme(
      displayLarge: GoogleFonts.orbitron(
        fontSize: 72, 
        fontWeight: FontWeight.w900, 
        color: textPrimary,
        letterSpacing: -2,
      ),
      displayMedium: GoogleFonts.orbitron(
        fontSize: 48, 
        fontWeight: FontWeight.w800, 
        color: textPrimary,
        letterSpacing: -1,
      ),
      displaySmall: GoogleFonts.orbitron(
        fontSize: 32, 
        fontWeight: FontWeight.bold, 
        color: primaryColor,
      ),
      headlineMedium: GoogleFonts.outfit(
        fontSize: 24, 
        fontWeight: FontWeight.w600, 
        color: textPrimary,
      ),
      titleLarge: GoogleFonts.outfit(
        fontSize: 20, 
        fontWeight: FontWeight.w500, 
        color: textPrimary,
      ),
      bodyLarge: GoogleFonts.outfit(
        fontSize: 18, 
        height: 1.6, 
        color: textSecondary,
      ),
      bodyMedium: GoogleFonts.outfit(
        fontSize: 16, 
        height: 1.6, 
        color: textSecondary,
      ),
    ),
  );
}