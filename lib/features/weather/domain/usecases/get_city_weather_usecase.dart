import '../entities/weather_entity.dart';
import '../repositories/weather_repository.dart';

class GetCityWeatherUseCase {
  final WeatherRepository repository;

  GetCityWeatherUseCase(this.repository);

  Future<WeatherEntity> call(String city) {
    return repository.getCityWeather(city);
  }
}
