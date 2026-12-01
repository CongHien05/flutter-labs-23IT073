import 'dart:async';

import 'package:flutter/material.dart';

import '../services/favorites.dart';
import '../services/location.dart';
import '../services/weather.dart';
import 'city_screen.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({
    super.key,
    this.weather = const WeatherModel(),
    this.favorites,
  });

  final WeatherModel weather;
  final FavoritesStore? favorites;

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  late final FavoritesStore _store = widget.favorites ?? FavoritesStore();
  List<City> _favorites = [];
  City _city = City.daNang;
  WeatherReport? _report;
  String? _error;
  bool _loading = true;
  bool _locating = false;
  bool _saving = false;
  bool _favoritesReady = false;
  int _request = 0;

  bool get _isFavorite => _favorites.any((city) => city.key == _city.key);

  @override
  void initState() {
    super.initState();
    unawaited(_loadFavorites());
    unawaited(_loadWeather(_city));
  }

  Future<void> _loadFavorites() async {
    try {
      final saved = await _store.load();
      if (!mounted) return;
      setState(() {
        _favorites = saved;
        _favoritesReady = true;
      });
    } catch (_) {
      if (mounted) _showMessage('Chưa đọc được thành phố yêu thích.');
    }
  }

  Future<void> _toggleFavorite() async {
    final saved = _isFavorite;
    final next = saved
        ? _favorites.where((city) => city.key != _city.key).toList()
        : [..._favorites, _city];
    setState(() => _saving = true);
    try {
      await _store.save(next);
      if (!mounted) return;
      setState(() => _favorites = next);
      _showMessage(saved ? 'Đã bỏ khỏi yêu thích' : 'Đã thêm vào yêu thích');
    } catch (_) {
      if (mounted) _showMessage('Chưa lưu được. Hãy thử lại.');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _loadWeather(City city) async {
    final request = ++_request;
    setState(() {
      _city = city;
      _loading = true;
      _error = null;
      _report = null;
    });

    try {
      final report = await widget.weather.getWeather(city);
      if (!mounted || request != _request) return;
      setState(() {
        _report = report;
        _loading = false;
      });
    } catch (_) {
      if (!mounted || request != _request) return;
      setState(() {
        _error = 'Chưa tải được thời tiết. Kiểm tra mạng rồi thử lại.';
        _loading = false;
      });
    }
  }

  Future<void> _chooseCity() async {
    final city = await Navigator.push<City>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            CityScreen(weather: widget.weather, favorites: _favorites),
      ),
    );
    if (mounted && city != null) await _loadWeather(city);
  }

  Future<void> _useLocation() async {
    setState(() => _locating = true);
    try {
      final city = await const LocationService().getCurrentLocation();
      if (mounted) await _loadWeather(city);
    } on FormatException catch (error) {
      if (mounted) _showMessage(error.message);
    } catch (_) {
      if (mounted) {
        _showMessage('Chưa xác định được vị trí. Hãy thử tìm thành phố.');
      }
    } finally {
      if (mounted) setState(() => _locating = false);
    }
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final report = _report;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clima'),
        actions: [
          IconButton(
            tooltip: _isFavorite ? 'Bỏ yêu thích' : 'Lưu yêu thích',
            onPressed: _city.canSave && _favoritesReady && !_saving
                ? _toggleFavorite
                : null,
            icon: Icon(_isFavorite ? Icons.bookmark : Icons.bookmark_outline),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _locating ? null : _chooseCity,
                        icon: const Icon(Icons.search),
                        label: const Text('Tìm thành phố'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      tooltip: 'Dùng vị trí hiện tại',
                      onPressed: _locating ? null : _useLocation,
                      icon: const Icon(Icons.my_location),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (_favorites.isNotEmpty) ...[
                  const Text(
                    'Yêu thích',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 6,
                    children: [
                      for (final city in _favorites)
                        ActionChip(
                          label: Text(city.name),
                          onPressed: _locating
                              ? null
                              : () => _loadWeather(city),
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),
                ],
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: const Color(0xFF145D8A),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: DefaultTextStyle(
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      height: 1.35,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _city.name,
                          style: const TextStyle(
                            fontSize: 33,
                            fontWeight: FontWeight.w800,
                            height: 1.1,
                          ),
                        ),
                        if (_city.region.isNotEmpty) Text(_city.region),
                        const SizedBox(height: 18),
                        if (_loading) ...[
                          const LinearProgressIndicator(
                            color: Colors.white,
                            semanticsLabel: 'Đang tải thời tiết',
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _locating
                                ? 'Đang tải thời tiết tại vị trí của bạn…'
                                : 'Đang tải thời tiết…',
                          ),
                        ] else if (_error != null) ...[
                          Semantics(liveRegion: true, child: Text(_error!)),
                          const SizedBox(height: 12),
                          FilledButton.tonal(
                            onPressed: () => _loadWeather(_city),
                            child: const Text('Thử lại'),
                          ),
                        ] else if (report != null) ...[
                          Icon(
                            _weatherIcon(report.condition),
                            color: const Color(0xFFFFDE8B),
                            size: 44,
                          ),
                          Text(
                            '${report.temperature.round()}°C',
                            style: const TextStyle(
                              fontSize: 62,
                              height: 1.05,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            report.condition.label,
                            style: const TextStyle(fontSize: 21),
                          ),
                          const SizedBox(height: 18),
                          Wrap(
                            spacing: 16,
                            runSpacing: 5,
                            children: [
                              Text('Độ ẩm ${report.humidity}%'),
                              Text('Gió ${report.wind.round()} km/h'),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Cập nhật ${report.observedAt.replaceFirst('T', ' · ')} (giờ địa phương)',
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                if (report != null) ...[
                  const SizedBox(height: 18),
                  const Text(
                    'Dự báo 3 ngày',
                    style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
                  ),
                  for (final (index, day) in report.forecast.indexed)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        _weatherIcon(day.condition),
                        color: const Color(0xFF145D8A),
                      ),
                      title: Text(
                        index == 0
                            ? 'Hôm nay'
                            : '${day.date.substring(8, 10)}/${day.date.substring(5, 7)}',
                      ),
                      subtitle: Text(day.condition.label),
                      trailing: Text(
                        '${day.low.round()}° / ${day.high.round()}°',
                      ),
                    ),
                  const Divider(),
                  Row(
                    children: [
                      const Expanded(child: Text('Dữ liệu: Open-Meteo')),
                      IconButton(
                        tooltip: 'Cập nhật thời tiết',
                        onPressed: _locating ? null : () => _loadWeather(_city),
                        icon: const Icon(Icons.refresh),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _weatherIcon(WeatherCondition condition) => switch (condition) {
    WeatherCondition.clear => Icons.wb_sunny_outlined,
    WeatherCondition.partlyCloudy => Icons.wb_cloudy_outlined,
    WeatherCondition.overcast || WeatherCondition.fog => Icons.cloud_outlined,
    WeatherCondition.drizzle ||
    WeatherCondition.rain ||
    WeatherCondition.showers => Icons.grain,
    WeatherCondition.snow => Icons.ac_unit,
    WeatherCondition.thunder => Icons.thunderstorm_outlined,
    WeatherCondition.unknown => Icons.thermostat,
  };
}
