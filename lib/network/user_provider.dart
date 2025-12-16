import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

// 1. Token Provider (jo aapke paas already hai)
final authTokenProvider = FutureProvider<String?>((ref) async {
  return await LocalStorage.getToken();
});

// 2. User ID Provider
final userIdProvider = FutureProvider<int>((ref) async {
  return await LocalStorage.getUserId(); // Directly get from storage
});

class LocalStorage {
  static const String _keyToken = "auth_token";
  static const String _keyUserId = "user_id"; // New key for user ID

  // Token methods...
  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyToken, token);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyToken);
  }

  static Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyToken);
  }

  // **NEW: User ID methods**
  static Future<void> saveUserId(int userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyUserId, userId);
    print("✅ User ID saved: $userId");
  }

  static Future<int> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyUserId) ?? 1;
  }

  static Future<void> clearUserId() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyUserId);
  }
}
