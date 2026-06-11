import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  //Light Theme Colors
  static const Color primaryLightColorLight = Color(0xFF3AC3CB);
  static const Color primaryColorLight = Color(0xFFF85187);
  static const Color correctColorLight = Colors.greenAccent;
  static const Color incorrectColorLight = Colors.redAccent;
  static const Color elevationColorLight = Color.fromARGB(255, 0, 180, 245);
  static const Color primaryTileColorLight = Colors.white;
  static const Color primaryHomePageCardLight = Colors.white;
  static const Color secondaryHomePageCardLight = Colors.cyanAccent;
  static const Color primaryContainerColorLight = Color.fromARGB(
    255,
    247,
    228,
    250,
  );

  static const Color secondaryTileColorLight = Color.fromARGB(
    255,
    92,
    247,
    255,
  );

  static const List<Color> noteColorsLight = [
    Color.fromRGBO(205, 143, 238, 1), // Soft lilac — gentle violet tint
    Color.fromRGBO(255, 255, 255, 1), // Pale amber — warm and readable
    Color.fromRGBO(255, 187, 225, 1), // Blush pink — soft and friendly
    Color.fromRGBO(158, 207, 212, 1),
  ];

  static const mainGradientLight = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[primaryLightColorLight, primaryColorLight],
  );

  //Dark Theme Colors

  static const Color primaryColorDark = Color(0xFF2E3C62);
  static const Color primaryHomePageCardDark = Color(0xFF2E3C62);
  static const Color secondaryHomePageCardDark = Color(0xFFF85187);
  static const Color secondaryColorDark = Color(0xFFF85187);
  static const Color primaryLightColorDark = Color.fromARGB(255, 243, 41, 105);
  static const Color primaryContainerColorDark = Color(0xFF2E3C62);
  static const Color primaryTileColorDark = Color(0xFFF85187);
  static const Color secondaryTileColorDark = Color.fromARGB(255, 85, 111, 182);
  static final Color correctColorDark = Colors.greenAccent.shade700;
  static final Color incorrectColorDark = Colors.redAccent.shade700;
  static const Color elevationColorDark = Colors.white;

  static const mainGradientDark = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[primaryColorDark, primaryLightColorDark],
  );

  static const List<Color> notesColorsDark = [
    Color.fromRGBO(140, 0, 255, 1),
    Color.fromRGBO(255, 196, 0, 1),
    Color(0xFFF85187),
    Color.fromRGBO(180, 229, 13, 1),
  ];
}
