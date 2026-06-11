import 'package:flutter/material.dart';
import 'package:studdy_buddy/utils/themes/custom_themes/icon_themes.dart';
import 'package:studdy_buddy/utils/themes/custom_themes/text_themes.dart';

class AppThemes {
  AppThemes._();
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    textTheme: TextThemes.lightTextTheme,
    iconTheme: IconThemes.lightIconTheme,
  );
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    textTheme: TextThemes.darkTextTheme,
    iconTheme: IconThemes.darkIconTheme,
  );
}
