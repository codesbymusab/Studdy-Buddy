import 'package:flutter/material.dart';
import 'package:studdy_buddy/utils/constants/colors.dart';
import 'package:studdy_buddy/utils/device/device_utility.dart';

LinearGradient mainGradinet(BuildContext context) =>
    DeviceUtils.isDarkMode(context) == true
    ? AppColors.mainGradientDark
    : AppColors.mainGradientLight;

Color primaryContainerColor(BuildContext context) =>
    DeviceUtils.isDarkMode(context) == true
    ? AppColors.primaryContainerColorDark
    : AppColors.primaryContainerColorLight;

Color primaryTileColor(BuildContext context) =>
    DeviceUtils.isDarkMode(context) == true
    ? AppColors.primaryTileColorDark
    : AppColors.primaryTileColorLight;

Color unselectedTileColor(BuildContext context) =>
    DeviceUtils.isDarkMode(context) == true
    ? AppColors.secondaryTileColorDark
    : AppColors.primaryTileColorLight;

Color selectedTileColor(BuildContext context) =>
    DeviceUtils.isDarkMode(context) == true
    ? AppColors.primaryTileColorDark
    : AppColors.secondaryTileColorLight;

Color primaryColor(BuildContext context) =>
    DeviceUtils.isDarkMode(context) == true
    ? AppColors.primaryColorDark
    : AppColors.primaryColorLight;

Color secondaryColor(BuildContext context) =>
    DeviceUtils.isDarkMode(context) == true
    ? AppColors.secondaryColorDark
    : AppColors.primaryColorLight;

Color primaryLightColor(BuildContext context) =>
    DeviceUtils.isDarkMode(context) == true
    ? AppColors.primaryLightColorDark
    : AppColors.primaryLightColorLight;

Color correctColor(BuildContext context) =>
    DeviceUtils.isDarkMode(context) == true
    ? AppColors.correctColorDark
    : AppColors.correctColorLight;

Color incorrrectColor(BuildContext context) =>
    DeviceUtils.isDarkMode(context) == true
    ? AppColors.incorrectColorDark
    : AppColors.incorrectColorLight;

Color elevationColor(BuildContext context) =>
    DeviceUtils.isDarkMode(context) == true
    ? AppColors.elevationColorDark
    : AppColors.elevationColorLight;

List<Color> notesColor(BuildContext context) =>
    DeviceUtils.isDarkMode(context) == true
    ? AppColors.notesColorsDark
    : AppColors.noteColorsLight;

Color primaryHomecardColor(BuildContext context) =>
    DeviceUtils.isDarkMode(context) == true
    ? AppColors.primaryHomePageCardDark
    : AppColors.primaryHomePageCardLight;

Color secondaryHomecardColor(BuildContext context) =>
    DeviceUtils.isDarkMode(context) == true
    ? AppColors.secondaryHomePageCardDark
    : AppColors.secondaryHomePageCardLight;
