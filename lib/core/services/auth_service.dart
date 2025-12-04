import 'dart:convert';
import 'package:harrowpaw/core/models/user_model.dart';
import 'package:harrowpaw/core/services/storage_service.dart';
import 'package:uuid/uuid.dart';

/// Authentication service for handling user login, registration, and session management
/// This is a mock implementation that can be replaced with actual backend integration
class AuthService {
  final StorageService _storageService;
  final _uuid = const Uuid();

  AuthService(this._storageService);

  /// Mock login - validates credentials and returns user data
  /// In production, this would call your backend API
  Future<UserModel?> login(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Basic validation
    if (email.isEmpty || password.isEmpty) {
      throw Exception('Email and password are required');
    }

    if (!email.contains('@')) {
      throw Exception('Invalid email format');
    }

    if (password.length < 6) {
      throw Exception('Password must be at least 6 characters');
    }

    // Mock: Check if user exists in storage
    final storedUserData = _storageService.userData;
    if (storedUserData != null) {
      final userData = json.decode(storedUserData);
      final storedEmail = userData['email'];

      // Simple mock validation - in production, verify password hash
      if (storedEmail == email) {
        return UserModel.fromJson(userData);
      }
    }

    // For demo purposes, allow any valid email/password combination
    // In production, this would verify against your backend
    final user = UserModel(
      id: _uuid.v4(),
      name: email.split('@')[0], // Use email prefix as name
      email: email,
      phone: '',
      userType: 'pet_owner',
      createdAt: DateTime.now(),
    );

    // Store user data
    await _storageService.setUserData(json.encode(user.toJson()));
    await _storageService.setLoggedIn(true);

    return user;
  }

  /// Mock registration - creates a new user account
  /// In production, this would call your backend API
  Future<UserModel> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String userType,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Validation
    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      throw Exception('All fields are required');
    }

    if (!email.contains('@')) {
      throw Exception('Invalid email format');
    }

    if (password.length < 6) {
      throw Exception('Password must be at least 6 characters');
    }

    // Create new user
    final user = UserModel(
      id: _uuid.v4(),
      name: name,
      email: email,
      phone: phone,
      userType: userType,
      createdAt: DateTime.now(),
    );

    // Store user data
    await _storageService.setUserData(json.encode(user.toJson()));
    await _storageService.setLoggedIn(true);

    return user;
  }

  /// Get current user from storage
  Future<UserModel?> getCurrentUser() async {
    final userData = _storageService.userData;
    if (userData == null) return null;

    try {
      return UserModel.fromJson(json.decode(userData));
    } catch (e) {
      return null;
    }
  }

  /// Logout - clear user session
  Future<void> logout() async {
    await _storageService.clearAuthData();
  }

  /// Check if user is logged in
  bool get isLoggedIn => _storageService.isLoggedIn;

  /// Mock forgot password - sends password reset email
  /// In production, this would call your backend API
  Future<void> sendPasswordResetEmail(String email) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    if (email.isEmpty || !email.contains('@')) {
      throw Exception('Invalid email format');
    }

    // In production, this would trigger a password reset email
    // For now, just simulate success
  }

  /// Mock Google Sign-In
  /// In production, implement actual Google Sign-In flow
  Future<UserModel?> signInWithGoogle() async {
    await Future.delayed(const Duration(seconds: 1));
    throw UnimplementedError(
      'Google Sign-In requires OAuth configuration. '
      'Please set up Google Sign-In in Google Cloud Console.',
    );
  }

  /// Mock Facebook Sign-In
  /// In production, implement actual Facebook Sign-In flow
  Future<UserModel?> signInWithFacebook() async {
    await Future.delayed(const Duration(seconds: 1));
    throw UnimplementedError(
      'Facebook Sign-In requires OAuth configuration. '
      'Please set up Facebook Login in Facebook Developer Portal.',
    );
  }
}
