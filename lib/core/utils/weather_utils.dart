// lib/core/utils/weather_utils.dart

import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../constants/app_strings.dart';

class WeatherUtils {
  WeatherUtils._();

  static String formatTemp(double temp) => '${temp.round()}°';

  static String formatVisibility(double km) {
    return '${km.toStringAsFixed(1)} ${AppStrings.kmUnit}';
  }

  static Color humidityColor(int humidity) {
    if (humidity < 40) return AppColors.accentAmber;
    if (humidity < 70) return AppColors.accentCyan;
    return AppColors.accentBlue;
  }

  static String humidityLabel(int h) {
    if (h < 30) return AppStrings.humidityVeryDry;
    if (h < 60) return AppStrings.humidityComfortable;
    if (h < 80) return AppStrings.humidityHumid;
    return AppStrings.humidityVeryHumid;
  }

  static String visibilityLabel(double vKm) {
    if (vKm >= 10.0) return AppStrings.visibilityExcellent;
    if (vKm >= 5.0)  return AppStrings.visibilityGood;
    if (vKm >= 2.0)  return AppStrings.visibilityModerate;
    return AppStrings.visibilityPoor;
  }
}
