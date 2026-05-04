// lib/features/weather/domain/repositories/weather_repository.dart

import '../../../../core/utils/failure.dart';
import '../entities/weather_entity.dart';

abstract class WeatherRepository {
  Future<({WeatherEntity? data, Failure? failure})> getCurrentWeather(String cityName);
}
