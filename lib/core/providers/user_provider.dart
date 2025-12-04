import 'package:flutter/foundation.dart';
import 'package:harrowpaw/core/models/user_model.dart';
import 'package:harrowpaw/core/services/auth_service.dart';
import 'package:harrowpaw/core/services/storage_service.dart';

/// User provider for managing authentication state across the app
class UserProvider extends ChangeNotifier {
  final AuthService _authService;
  final StorageService _storageService;

  UserModel? _user;
  bool _isLoading = false;
  String? _errorMessage;

  UserProvider({
    required AuthService authService,
    required StorageService storageService,
  }) : _authService = authService,
       _storageService = storageService {
    _initialize();
  }

  // Getters
  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isLoggedIn => _user != null && _authService.isLoggedIn;
  bool get isOnboardingComplete => _storageService.isOnboardingComplete;

  /// Initialize provider - load user from storage if logged in
  Future<void> _initialize() async {
    if (_authService.isLoggedIn) {
      _user = await _authService.getCurrentUser();
      notifyListeners();
    }
  }

  /// Login with email and password
  Future<bool> login(String email, String password) async {
    _setLoading(true);
    _clearError();

    try {
      _user = await _authService.login(email, password);
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  /// Register new user
  Future<bool> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String userType,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      _user = await _authService.register(
        name: name,
        email: email,
        phone: phone,
        password: password,
        userType: userType,
      );
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  /// Logout current user
  Future<void> logout() async {
    await _authService.logout();
    _user = null;
    _clearError();
    notifyListeners();
  }

  /// Send password reset email
  Future<bool> sendPasswordResetEmail(String email) async {
    _setLoading(true);
    _clearError();

    try {
      await _authService.sendPasswordResetEmail(email);
      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  /// Sign in with Google
  Future<bool> signInWithGoogle() async {
    _setLoading(true);
    _clearError();

    try {
      _user = await _authService.signInWithGoogle();
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  /// Sign in with Facebook
  Future<bool> signInWithFacebook() async {
    _setLoading(true);
    _clearError();

    try {
      _user = await _authService.signInWithFacebook();
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  /// Mark onboarding as complete
  Future<void> completeOnboarding() async {
    await _storageService.setOnboardingComplete(true);
    notifyListeners();
  }

  /// Refresh user data
  Future<void> refreshUser() async {
    _user = await _authService.getCurrentUser();
    notifyListeners();
  }

  // Helper methods
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String message) {
    _errorMessage = message;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
  }

  /// Clear error message
  void clearError() {
    _clearError();
    notifyListeners();
  }
}
