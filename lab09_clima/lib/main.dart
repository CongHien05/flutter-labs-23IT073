import 'package:flutter/material.dart';

import 'screens/location_screen.dart';
import 'services/favorites.dart';
import 'services/weather.dart';

void main() => runApp(const ClimaApp());

class ClimaApp extends StatelessWidget {
  const ClimaApp({
    super.key,
    this.weather = const WeatherModel(),
    this.favorites,
  });

  final WeatherModel weather;
  final FavoritesStore? favorites;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Clima',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF146596)),
        scaffoldBackgroundColor: const Color(0xFFF0F6FB),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF145D8A),
          foregroundColor: Colors.white,
        ),
      ),
      home: LocationScreen(weather: weather, favorites: favorites),
    );
  }
}
