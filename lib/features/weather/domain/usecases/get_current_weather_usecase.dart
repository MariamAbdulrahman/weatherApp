// lib/features/weather/domain/usecases/get_current_weather_usecase.dart

import '../../../../core/utils/failure.dart';
import '../entities/weather_entity.dart';
import '../repositories/weather_repository.dart';

class GetCurrentWeatherUseCase {
  final WeatherRepository repository;

  GetCurrentWeatherUseCase(this.repository);

  Future<({WeatherEntity? data, Failure? failure})> execute(String cityName) {
    return repository.getCurrentWeather(cityName);
  }
}
