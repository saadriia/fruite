import 'package:shared_preferences/shared_preferences.dart';

class Prefs {
  static SharedPreferences? _instance;

  static Future<void> init() async {
    _instance = await SharedPreferences.getInstance();
  }

  static Future<bool> setBool(String key, bool value) async {
    final prefs = _instance ?? await SharedPreferences.getInstance();
    _instance = prefs;
    return prefs.setBool(key, value);
  }

  static Future<bool> setString(String key, String value) async {
    final prefs = _instance ?? await SharedPreferences.getInstance();
    _instance = prefs;
    return prefs.setString(key, value);
  }

  static bool getBool(String key) {
    return _instance?.getBool(key) ?? false;
  }

  static String getString(String key) {
    return _instance?.getString(key) ?? "";
  }
}
