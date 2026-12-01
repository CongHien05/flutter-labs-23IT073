import 'networking.dart';

class City {
  const City({
    required this.name,
    required this.latitude,
    required this.longitude,
    this.region = '',
  });

  static const daNang = City(
    name: 'Đà Nẵng',
    latitude: 16.0678,
    longitude: 108.2208,
    region: 'Việt Nam',
  );
  static const currentLocation = 'Vị trí hiện tại';

  factory City.fromJson(Map<String, dynamic> data) {
    final name = data['name'] as String;
    final country = data['country'] as String?;
    final admin = data['admin1'] as String?;
    return City(
      name: name,
      latitude: (data['latitude'] as num).toDouble(),
      longitude: (data['longitude'] as num).toDouble(),
      region:
          data['region'] as String? ??
          {if (admin != null && admin != name) admin, ?country}.join(', '),
    );
  }

  final String name;
  final double latitude;
  final double longitude;
  final String region;

  bool get canSave => name != currentLocation;
  String get key =>
      '${latitude.toStringAsFixed(3)},${longitude.toStringAsFixed(3)}';

  Map<String, dynamic> toJson() => {
    'name': name,
    'latitude': latitude,
    'longitude': longitude,
    'region': region,
  };
}

enum WeatherCondition {
  clear('Trời quang'),
  partlyCloudy('Có mây rải rác'),
  overcast('Nhiều mây'),
  fog('Có sương mù'),
  drizzle('Mưa phùn'),
  rain('Có mưa'),
  snow('Có tuyết'),
  showers('Mưa rào'),
  thunder('Có dông'),
  unknown('Chưa rõ trạng thái');

  const WeatherCondition(this.label);
  final String label;

  static WeatherCondition fromCode(int code) => switch (code) {
    0 => clear,
    1 || 2 => partlyCloudy,
    3 => overcast,
    45 || 48 => fog,
    51 || 53 || 55 || 56 || 57 => drizzle,
    61 || 63 || 65 || 66 || 67 => rain,
    71 || 73 || 75 || 77 || 85 || 86 => snow,
    80 || 81 || 82 => showers,
    95 || 96 || 99 => thunder,
    _ => unknown,
  };
}

class ForecastDay {
  const ForecastDay({
    required this.date,
    required this.condition,
    required this.low,
    required this.high,
  });

  final String date;
  final WeatherCondition condition;
  final double low;
  final double high;
}

class WeatherReport {
  const WeatherReport({
    required this.temperature,
    required this.humidity,
    required this.wind,
    required this.condition,
    required this.observedAt,
    required this.forecast,
  });

  factory WeatherReport.fromJson(Map<String, dynamic> data) {
    final current = data['current'] as Map<String, dynamic>;
    final daily = data['daily'] as Map<String, dynamic>;
    final dates = daily['time'] as List;
    final codes = daily['weather_code'] as List;
    final highs = daily['temperature_2m_max'] as List;
    final lows = daily['temperature_2m_min'] as List;
    return WeatherReport(
      temperature: (current['temperature_2m'] as num).toDouble(),
      humidity: (current['relative_humidity_2m'] as num).round(),
      wind: (current['wind_speed_10m'] as num).toDouble(),
      condition: WeatherCondition.fromCode(current['weather_code'] as int),
      observedAt: current['time'] as String,
      forecast: [
        for (var index = 0; index < dates.length; index++)
          ForecastDay(
            date: dates[index] as String,
            condition: WeatherCondition.fromCode(codes[index] as int),
            low: (lows[index] as num).toDouble(),
            high: (highs[index] as num).toDouble(),
          ),
      ],
    );
  }

  final double temperature;
  final int humidity;
  final double wind;
  final WeatherCondition condition;
  final String observedAt;
  final List<ForecastDay> forecast;
}

class WeatherModel {
  const WeatherModel({this.network = const NetworkHelper()});

  final NetworkHelper network;

  Future<List<City>> searchCities(String name) async {
    final url = Uri.https('geocoding-api.open-meteo.com', '/v1/search', {
      'name': name,
      'language': 'vi',
      'count': '8',
    });
    final data = await network.getData(url);
    final matches = data['results'] as List? ?? [];
    return [
      for (final match in matches) City.fromJson(match as Map<String, dynamic>),
    ];
  }

  Future<WeatherReport> getWeather(City city) async {
    final url = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': city.latitude.toString(),
      'longitude': city.longitude.toString(),
      'current':
          'temperature_2m,relative_humidity_2m,weather_code,wind_speed_10m',
      'daily': 'weather_code,temperature_2m_max,temperature_2m_min',
      'temperature_unit': 'celsius',
      'wind_speed_unit': 'kmh',
      'timezone': 'auto',
      'forecast_days': '3',
    });
    return WeatherReport.fromJson(await network.getData(url));
  }
}
