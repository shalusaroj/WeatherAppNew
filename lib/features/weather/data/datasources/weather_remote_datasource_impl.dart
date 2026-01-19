import 'package:dio/dio.dart' show Dio;

import '../../../../core/constants/api_constants.dart';
import '../../../../core/utils/env_helper.dart';
import '../models/weather_model.dart';
import 'weather_remote_datasource.dart';

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  final Dio dio;

  WeatherRemoteDataSourceImpl(this.dio);

  @override
  Future<WeatherModel> getWeatherByCity(String city) async {
    final response = await dio.get(
      ApiConstants.weatherPath,
      queryParameters: {
        'q': city,
        'appid': Env.apiKey,
        'units': 'metric',
      },
    );

    return WeatherModel.fromJson(response.data);
  }
}
