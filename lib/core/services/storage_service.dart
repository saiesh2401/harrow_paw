import 'package:shared_preferences/shared_preferences.dart';

/// Service for managing local storage using SharedPreferences
class StorageService {
  static const String _keyOnboardingComplete = 'onboarding_complete';
  static const String _keyIsLoggedIn = 'is_logged_in';
  static const String _keyUserData = 'user_data';

  final SharedPreferences _prefs;

  StorageService(this._prefs);

  /// Initialize the storage service
  static Future<StorageService> init() async {
    final prefs = await SharedPreferences.getInstance();
    return StorageService(prefs);
  }

  // Onboarding
  bool get isOnboardingComplete =>
      _prefs.getBool(_keyOnboardingComplete) ?? false;

  Future<bool> setOnboardingComplete(bool value) =>
      _prefs.setBool(_keyOnboardingComplete, value);

  // Login state
  bool get isLoggedIn => _prefs.getBool(_keyIsLoggedIn) ?? false;

  Future<bool> setLoggedIn(bool value) => _prefs.setBool(_keyIsLoggedIn, value);

  // User data
  String? get userData => _prefs.getString(_keyUserData);

  Future<bool> setUserData(String jsonData) =>
      _prefs.setString(_keyUserData, jsonData);

  Future<bool> clearUserData() => _prefs.remove(_keyUserData);

  /// Clear all stored data (useful for logout)
  Future<bool> clearAll() => _prefs.clear();

  /// Clear only auth-related data (keeps onboarding status)
  Future<void> clearAuthData() async {
    await _prefs.remove(_keyIsLoggedIn);
    await _prefs.remove(_keyUserData);
  }
}
