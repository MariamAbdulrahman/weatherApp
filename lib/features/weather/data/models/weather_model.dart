// lib/features/weather/data/models/weather_model.dart

import '../../domain/entities/weather_entity.dart';

class WeatherModel extends WeatherEntity {
  WeatherModel({
    required super.cityName,
    required super.temperature,
    required super.conditionText,
    required super.conditionIcon,
    required super.humidity,
    required super.visibility,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    var location = json['location'];
    var current = json['current'];
    var condition = current['condition'];
    
    return WeatherModel(
      cityName: location['name'] ?? '',
      temperature: (current['temp_c'] as num?)?.toDouble() ?? 0.0,
      conditionText: condition['text'] ?? '',
      conditionIcon: condition['icon'] != null ? 'https:${condition['icon']}' : '',
      humidity: current['humidity'] as int? ?? 0,
      visibility: (current['vis_km'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
