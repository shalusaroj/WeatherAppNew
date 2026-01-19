import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_city_weather_usecase.dart';
import 'weather_event.dart';
import 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final GetCityWeatherUseCase getWeather;

  WeatherBloc(this.getWeather) : super(WeatherInitial()) {
    on<FetchWeather>((event, emit) async {
      emit(WeatherLoading());
      try {
        final data = await getWeather(event.city);
        emit(WeatherLoaded(data));
      } catch (_) {
        emit(WeatherError("Failed to load weather"));
      }
    });
  }
}
