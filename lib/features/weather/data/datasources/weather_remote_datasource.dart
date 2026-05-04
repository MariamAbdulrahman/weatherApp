// lib/features/weather/data/datasources/weather_remote_datasource.dart

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/constants/api_constants.dart';
import '../models/weather_model.dart';
import '../../../../core/utils/failure.dart';

abstract class WeatherRemoteDataSource {
  Future<WeatherModel> getCurrentWeather(String cityName);
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  final http.Client client;
  WeatherRemoteDataSourceImpl(this.client);

  @override
  Future<WeatherModel> getCurrentWeather(String cityName) async {
    final queryParameters = {
      'key': ApiConstants.apiKey,
      'q': cityName,
      'lang': ApiConstants.lang,
    };

    final uri = Uri.http(
      ApiConstants.authority,
      ApiConstants.currentWeatherEndpoint,
      queryParameters,
    );

    try {
      final response = await client.get(uri).timeout(
        const Duration(milliseconds: ApiConstants.timeoutMs),
      );

      if (response.statusCode == 200) {
        final decoded = json.decode(utf8.decode(response.bodyBytes));
        return WeatherModel.fromJson(decoded);
      } else if (response.statusCode == 400 || response.statusCode == 404) {
        throw const NotFoundFailure();
      } else {
        throw const ServerFailure();
      }
    } catch (e) {
      if (e is Failure) rethrow;
      throw const NetworkFailure();
    }
  }
}
