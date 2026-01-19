import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'core/network/dio_client.dart';
import 'features/weather/data/datasources/weather_remote_datasource_impl.dart';
import 'features/weather/data/repositories/weather_repository_impl.dart';
import 'features/weather/domain/usecases/get_city_weather_usecase.dart';
import 'features/weather/presentation/bloc/weather_bloc.dart';
import 'features/weather/presentation/pages/home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");

  final dio = DioClient.create();
  final datasource = WeatherRemoteDataSourceImpl(dio);
  final repository = WeatherRepositoryImpl(datasource);
  final usecase = GetCityWeatherUseCase(repository);

  runApp(
    BlocProvider(
      create: (_) => WeatherBloc(usecase),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
