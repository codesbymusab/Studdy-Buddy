import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DarkmodeUtils extends ChangeNotifier {
  static final String _brightnessKey = 'brightness';
  static SharedPreferences? _instance;
  static bool _darkMode = false;

  static Future<void> init() async {
    _instance = await SharedPreferences.getInstance();
    if (_instance!.containsKey(_brightnessKey)) {
      _darkMode = _instance!.getBool(_brightnessKey)!;
    } else {
      _instance!.setBool(_brightnessKey, false);
    }
  }

  Future<void> toggleDarkMode() async {
    _instance ?? await init();
    _instance!.setBool(_brightnessKey, !_darkMode);
    _darkMode = !_darkMode;
    notifyListeners();
  }

  bool isDarkMode(BuildContext context) {
    return _darkMode;
  }
}
