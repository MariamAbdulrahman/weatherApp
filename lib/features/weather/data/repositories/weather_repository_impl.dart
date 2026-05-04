// lib/features/weather/data/repositories/weather_repository_impl.dart

import '../../domain/entities/weather_entity.dart';
import '../../domain/repositories/weather_repository.dart';
import '../datasources/weather_remote_datasource.dart';
import '../../../../core/utils/failure.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  const WeatherRepositoryImpl(this._dataSource);

  final WeatherRemoteDataSource _dataSource;

  @override
  Future<({WeatherEntity? data, Failure? failure})> getCurrentWeather(
    String cityName,
  ) async {
    try {
      final model = await _dataSource.getCurrentWeather(cityName);
      return (data: model, failure: null);
    } catch (e) {
      if (e is Failure) return (data: null, failure: e);
      return const (data: null, failure: UnknownFailure());
    }
  }
}
