import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class StorageService {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Save token
  static Future<bool> saveToken(String token) async {
    return await _prefs!.setString('auth_token', token);
  }

  // Get token
  static String? getToken() {
    return _prefs!.getString('auth_token');
  }

  // Remove token
  static Future<bool> removeToken() async {
    return await _prefs!.remove('auth_token');
  }

  // Save user data
  static Future<bool> saveUser(Map<String, dynamic> user) async {
    return await _prefs!.setString('user_data', jsonEncode(user));
  }

  // Get user data
  static Map<String, dynamic>? getUser() {
    final userData = _prefs!.getString('user_data');
    if (userData != null) {
      return jsonDecode(userData);
    }
    return null;
  }

  // Remove user data
  static Future<bool> removeUser() async {
    return await _prefs!.remove('user_data');
  }

  // Check if logged in
  static bool isLoggedIn() {
    return getToken() != null;
  }

  // Save any string
  static Future<bool> saveString(String key, String value) async {
    return await _prefs!.setString(key, value);
  }

  // Get any string
  static String? getString(String key) {
    return _prefs!.getString(key);
  }

  // Clear all data (logout)
  static Future<bool> clearAll() async {
    return await _prefs!.clear();
  }

  // Save list of favorites
  static Future<bool> saveFavorites(List<String> carIds) async {
    return await _prefs!.setStringList('favorites', carIds);
  }

  // Get favorites
  static List<String> getFavorites() {
    return _prefs!.getStringList('favorites') ?? [];
  }
}