import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'weather.dart';

class FavoritesStore {
  static const _storageKey = 'clima.favoriteCities';
  late final _preferences = SharedPreferencesAsync();

  Future<List<City>> load() async {
    final stored = await _preferences.getStringList(_storageKey) ?? [];
    final cities = <City>[];
    for (final item in stored) {
      try {
        cities.add(City.fromJson(jsonDecode(item) as Map<String, dynamic>));
      } on FormatException {
        // A malformed entry should not hide other saved cities.
      } on TypeError {
        // An entry written in an unsupported format can be skipped.
      }
    }
    return cities;
  }

  Future<void> save(List<City> cities) {
    return _preferences.setStringList(_storageKey, [
      for (final city in cities) jsonEncode(city.toJson()),
    ]);
  }
}
