import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';

/// Service for managing local storage using Hive and FlutterSecureStorage
class StorageService {
  static const String _authBoxName = 'authBox';
  static const String _settingsBoxName = 'settingsBox';

  final FlutterSecureStorage _secureStorage;
  Box? _authBox;
  Box? _settingsBox;

  StorageService({FlutterSecureStorage? secureStorage})
    : _secureStorage = secureStorage ?? const FlutterSecureStorage();

  /// Initialize Hive and open boxes
  Future<void> init() async {
    await Hive.initFlutter();
    _authBox = await Hive.openBox(_authBoxName);
    _settingsBox = await Hive.openBox(_settingsBoxName);
  }

  // ========== Secure Storage Methods (for tokens) ==========

  /// Save auth token securely
  Future<void> saveToken(String token) async {
    await _secureStorage.write(key: 'auth_token', value: token);
  }

  /// Get auth token
  Future<String?> getToken() async {
    return await _secureStorage.read(key: 'auth_token');
  }

  /// Delete auth token
  Future<void> deleteToken() async {
    await _secureStorage.delete(key: 'auth_token');
  }

  /// Save refresh token securely
  Future<void> saveRefreshToken(String token) async {
    await _secureStorage.write(key: 'refresh_token', value: token);
  }

  /// Get refresh token
  Future<String?> getRefreshToken() async {
    return await _secureStorage.read(key: 'refresh_token');
  }

  /// Delete refresh token
  Future<void> deleteRefreshToken() async {
    await _secureStorage.delete(key: 'refresh_token');
  }

  /// Clear all secure storage
  Future<void> clearSecureStorage() async {
    await _secureStorage.deleteAll();
  }

  // ========== Hive Storage Methods (for general data) ==========

  /// Save user data
  Future<void> saveUserData(Map<String, dynamic> userData) async {
    await _authBox?.put('user_data', userData);
  }

  /// Get user data
  Map<String, dynamic>? getUserData() {
    final data = _authBox?.get('user_data');
    return data != null ? Map<String, dynamic>.from(data) : null;
  }

  /// Delete user data
  Future<void> deleteUserData() async {
    await _authBox?.delete('user_data');
  }

  /// Save setting
  Future<void> saveSetting(String key, dynamic value) async {
    await _settingsBox?.put(key, value);
  }

  /// Get setting
  T? getSetting<T>(String key) {
    return _settingsBox?.get(key) as T?;
  }

  /// Delete setting
  Future<void> deleteSetting(String key) async {
    await _settingsBox?.delete(key);
  }

  /// Clear all Hive data
  Future<void> clearAllData() async {
    await _authBox?.clear();
    await _settingsBox?.clear();
  }

  /// Check if user is logged in
  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  /// Complete logout - clear all storage
  Future<void> logout() async {
    await deleteToken();
    await deleteRefreshToken();
    await deleteUserData();
    await clearSecureStorage();
  }
}
