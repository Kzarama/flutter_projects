import 'package:shared_preferences/shared_preferences.dart';

class StoreService {
  static Future<T> getStore<T>(String key, T? defaultParam) async {
    final prefs = await SharedPreferences.getInstance();
    final Object? value = prefs.get(key);

    if (value == null) return defaultParam as T;

    if (value is T) {
      return value as T;
    } else {
      return defaultParam as T;
    }
  }

  static Future<void> setStore(String key, dynamic value) async {
    final prefs = await SharedPreferences.getInstance();

    if (value is bool) {
      await prefs.setBool(key, value);
    } else if (value is String) {
      await prefs.setString(key, value);
    } else if (value is double) {
      await prefs.setDouble(key, value);
    } else {
      throw Exception('Tipo no soportado');
    }
  }
}
