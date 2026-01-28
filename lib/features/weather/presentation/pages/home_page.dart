import 'package:flutter/material.dart';
import 'package:weatherapp/widget/info_grid.dart';

import '../../../../widget/forecast_tile.dart';
import '../../../../widget/header_card.dart';
import '../../../../widget/small_weather_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const HeaderCard(),
            const SizedBox(height: 16),

            Row(
              children: const [
                Expanded(
                  child: SmallWeatherCard(
                    title: "Evening",
                    temp: "16°C",
                    subtitle: "Sunny",
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: SmallWeatherCard(
                    title: "Night",
                    temp: "10°C",
                    subtitle: "Rainy",
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),
            const InfoGrid(),
            const SizedBox(height: 16),

            const ForecastTile(title: "Tomorrow"),
            const ForecastTile(title: "3 Days"),
            const ForecastTile(title: "7 Days"),
            const ForecastTile(title: "Month"),
          ],
        ),
      ),
    );
  }
}
