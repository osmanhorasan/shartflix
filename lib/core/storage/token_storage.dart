
import 'package:shared_preferences/shared_preferences.dart';

class TokenStorage {
  static const _keyAccess = 'access_token';
  static const _keyRefresh = 'refresh_token';

  Future<void> saveTokens({String? access, String? refresh}) async {
    final prefs = await SharedPreferences.getInstance();
    if (access != null) {
      await prefs.setString(_keyAccess, access);
    }
    if (refresh != null) {
      await prefs.setString(_keyRefresh, refresh);
    }
  }

  Future<String?> get accessToken async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyAccess);
  }

  Future<String?> get refreshToken async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyRefresh);
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyAccess);
    await prefs.remove(_keyRefresh);
  }
}
