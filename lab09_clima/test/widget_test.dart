import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lab09_clima/main.dart';
import 'package:lab09_clima/services/favorites.dart';
import 'package:lab09_clima/services/networking.dart';
import 'package:lab09_clima/services/weather.dart';

const sampleWeather = {
  'current': {
    'temperature_2m': 27.4,
    'relative_humidity_2m': 68,
    'wind_speed_10m': 11.2,
    'weather_code': 0,
    'time': '2025-06-14T08:00',
  },
  'daily': {
    'time': ['2025-06-14', '2025-06-15', '2025-06-16'],
    'weather_code': [0, 3, 80],
    'temperature_2m_min': [23, 24, 23],
    'temperature_2m_max': [30, 29, 28],
  },
};

http.Response jsonResponse(Object data) => http.Response(
  jsonEncode(data),
  200,
  headers: {'content-type': 'application/json; charset=utf-8'},
);

class MemoryFavorites extends FavoritesStore {
  List<City> _cities = [];

  @override
  Future<List<City>> load() async => List.of(_cities);

  @override
  Future<void> save(List<City> cities) async => _cities = List.of(cities);
}

void main() {
  testWidgets('Default weather, error retry, search and favorites', (
    tester,
  ) async {
    var forecastAttempts = 0;
    final failedRequest = Completer<void>();
    final favorites = MemoryFavorites();
    final client = MockClient((request) async {
      if (request.url.path == '/v1/forecast') {
        forecastAttempts++;
        if (forecastAttempts == 1) {
          await failedRequest.future;
          return http.Response('', 503);
        }
        expect(request.url.queryParameters['forecast_days'], '3');
        return jsonResponse(sampleWeather);
      }

      final query = request.url.queryParameters['name'];
      if (query == 'Hà Nội') {
        return jsonResponse({
          'results': [
            {
              'name': 'Hà Nội',
              'latitude': 21.02,
              'longitude': 105.83,
              'country': 'Việt Nam',
            },
          ],
        });
      }
      return jsonResponse({});
    });
    final weather = WeatherModel(network: NetworkHelper(client: client));
    await tester.pumpWidget(ClimaApp(weather: weather, favorites: favorites));
    expect(find.text('Đang tải thời tiết…'), findsOneWidget);
    failedRequest.complete();
    await tester.pumpAndSettle();
    expect(find.text('Đà Nẵng'), findsOneWidget);
    expect(find.textContaining('Chưa tải được thời tiết'), findsOneWidget);

    await tester.tap(find.text('Thử lại'));
    await tester.pumpAndSettle();
    expect(find.text('27°C'), findsOneWidget);
    expect(find.text('Độ ẩm 68%'), findsOneWidget);
    expect(find.text('Gió 11 km/h'), findsOneWidget);

    await tester.tap(find.text('Tìm thành phố'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'xyzxyz');
    await tester.tap(find.text('Tìm kiếm'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Không tìm thấy thành phố'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Hà Nội');
    await tester.tap(find.text('Tìm kiếm'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, 'Hà Nội'));
    await tester.pumpAndSettle();
    expect(find.text('Hà Nội'), findsOneWidget);
    await tester.tap(find.byTooltip('Lưu yêu thích'));
    await tester.pumpAndSettle();
    expect((await favorites.load()).single.name, 'Hà Nội');
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(ClimaApp(weather: weather, favorites: favorites));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(ActionChip, 'Hà Nội'), findsOneWidget);
  });

  test(
    'Weather model maps three daily entries and keeps unknown codes neutral',
    () {
      final report = WeatherReport.fromJson(sampleWeather);
      expect(report.forecast, hasLength(3));
      expect(report.forecast.last.condition, WeatherCondition.showers);
      expect(WeatherCondition.fromCode(-1), WeatherCondition.unknown);
      expect(City.fromJson(City.daNang.toJson()).key, City.daNang.key);
    },
  );
}
