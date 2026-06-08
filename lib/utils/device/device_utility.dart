import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/utils/device/darkmode_utils.dart';
import 'package:url_launcher/url_launcher.dart';

class DeviceUtils {
  DeviceUtils._();
  static bool isDarkMode(BuildContext context) {
    // return MediaQuery.of(context).platformBrightness == Brightness.dark;
    return context.read<DarkmodeUtils>().isDarkMode(context);
  }

  static Future<bool> makePhonecall(String phoneNumber) async {
    final Uri uri = Uri(scheme: 'tel', path: phoneNumber);
    return await launchUrl(uri);
  }

  static Future<bool> openWebsite(String url) async {
    return await launchUrl(Uri.parse(url), mode: LaunchMode.inAppBrowserView);
  }

  static Future<bool> sendMail(String email) async {
    final Uri uri = Uri(scheme: 'mailto', path: email);
    return await launchUrl(uri);
  }
}
