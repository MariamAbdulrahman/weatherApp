// lib/features/weather/presentation/providers/weather_providers.dart

import 'package:http/http.dart' as http;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/weather_remote_datasource.dart';
import '../../data/repositories/weather_repository_impl.dart';
import '../../domain/entities/weather_entity.dart';
import '../../domain/repositories/weather_repository.dart';
import '../../domain/usecases/get_current_weather_usecase.dart';
import '../../../../core/utils/failure.dart';

// ── البنية التحتية ─────────────────────────────────────────────────────────

final httpClientProvider = Provider<http.Client>((ref) {
  final client = http.Client();
  ref.onDispose(client.close);
  return client;
});

final weatherDataSourceProvider = Provider<WeatherRemoteDataSource>((ref) {
  return WeatherRemoteDataSourceImpl(ref.watch(httpClientProvider));
});

final weatherRepositoryProvider = Provider<WeatherRepository>((ref) {
  return WeatherRepositoryImpl(ref.watch(weatherDataSourceProvider));
});

// ── حالات الاستخدام ────────────────────────────────────────────────────────

final getCurrentWeatherUseCaseProvider =
    Provider<GetCurrentWeatherUseCase>((ref) {
  return GetCurrentWeatherUseCase(ref.watch(weatherRepositoryProvider));
});

// ── حالة البحث ─────────────────────────────────────────────────────────────

final searchQueryProvider = StateProvider<String>((ref) => '');

// ── حالة الطقس الحالي ─────────────────────────────────────────────────────

typedef WeatherResult = ({WeatherEntity? data, Failure? failure});

class WeatherNotifier extends StateNotifier<AsyncValue<WeatherResult?>> {
  WeatherNotifier(this._useCase) : super(const AsyncValue.data(null));

  final GetCurrentWeatherUseCase _useCase;

  Future<void> fetchWeather(String city) async {
    if (city.trim().isEmpty) return;
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _useCase.execute(city));
  }

  void reset() => state = const AsyncValue.data(null);
}

final weatherNotifierProvider =
    StateNotifierProvider<WeatherNotifier, AsyncValue<WeatherResult?>>(
  (ref) => WeatherNotifier(ref.watch(getCurrentWeatherUseCaseProvider)),
);

// ── وضع الثيم ──────────────────────────────────────────────────────────────

final themeModeProvider = StateProvider<bool>((ref) => true);
