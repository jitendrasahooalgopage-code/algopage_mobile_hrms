import 'package:get_storage/get_storage.dart';

class StorageService {
  static final GetStorage _box = GetStorage();

  static const String tokenKey = "token";
  static const String userKey = "user";

  /// Save Token
  static Future<void> saveToken(String token) async {
    await _box.write(tokenKey, token);
  }

  /// Get Token
  static String? getToken() {
    return _box.read(tokenKey);
  }

  /// Save User
  static Future<void> saveUser(Map<String, dynamic> user) async {
    await _box.write(userKey, user);
  }

  /// Get User
  static Map<String, dynamic>? getUser() {
    return _box.read(userKey);
  }

  /// Logout
  static Future<void> clear() async {
    await _box.erase();
  }

  /// Check Login
  static bool isLoggedIn() {
    return getToken() != null;
  }
}