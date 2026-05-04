// lib/features/weather/domain/entities/weather_entity.dart

class WeatherEntity {
  final String cityName;
  final double temperature; // مئوية
  final String conditionText;
  final String conditionIcon;
  final int humidity; // نسبة مئوية
  final double visibility; // بالكيلومتر

  WeatherEntity({
    required this.cityName,
    required this.temperature,
    required this.conditionText,
    required this.conditionIcon,
    required this.humidity,
    required this.visibility,
  });
}
