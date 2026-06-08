import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../constants/colors.dart';

class TextThemes {
  TextThemes._();
  static TextTheme lightTextTheme = GoogleFonts.quicksandTextTheme(
    TextTheme(
      bodyLarge: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
      bodyMedium: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
      bodySmall: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.black,
        fontSize: 25,
      ),
      headlineLarge: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.black87,
        fontSize: 40,
      ),
      headlineMedium: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.black87,
        fontSize: 20,
      ),
      headlineSmall: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.black87,
        fontSize: 15,
      ),
      labelLarge: TextStyle(
        fontWeight: FontWeight.bold,
        color: AppColors.primaryLightColorLight,
        fontSize: 15,
      ),

      labelMedium: TextStyle(
        fontWeight: FontWeight.bold,
        color: AppColors.primaryColorLight,
        fontSize: 25,
      ),
      labelSmall: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.white,
        fontSize: 15,
      ),
    ),
  );
  static TextTheme darkTextTheme = GoogleFonts.quicksandTextTheme(
    TextTheme(
      bodyLarge: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
      bodyMedium: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
      bodySmall: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.white,
        fontSize: 25,
      ),
      headlineLarge: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.white,
        fontSize: 40,
      ),
      headlineMedium: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.white,
        fontSize: 20,
      ),
      headlineSmall: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.white,
        fontSize: 15,
      ),
      labelLarge: TextStyle(
        fontWeight: FontWeight.bold,
        color: AppColors.primaryLightColorDark,
        fontSize: 15,
      ),
      labelMedium: TextStyle(
        fontWeight: FontWeight.bold,
        color: AppColors.primaryColorDark,
        fontSize: 25,
      ),
      labelSmall: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.black,
        fontSize: 15,
      ),
    ),
  );
}
