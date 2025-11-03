import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import 'api_service.dart';

class AuthService {
  // Singleton pattern
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final ApiService _apiService = ApiService();

  User? _currentUser;
  String? _authToken;

  final StreamController<User?> _userStreamController =
  StreamController<User?>.broadcast();

  Stream<User?> get userStream => _userStreamController.stream;
  User? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null && _authToken != null;

  // Initialize auth state
  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    _authToken = prefs.getString('auth_token');

    if (_authToken != null) {
      _apiService.setAuthToken(_authToken);
      await _loadUserProfile();
    }
  }

  // Login with email and password
  Future<bool> login(String email, String password) async {
    try {
      // In production, call your actual API
      // final response = await _apiService.post('auth/login', {
      //   'email': email,
      //   'password': password,
      // });

      // Mock successful login
      await Future.delayed(Duration(seconds: 1));

      _authToken = 'mock_token_${DateTime.now().millisecondsSinceEpoch}';
      _apiService.setAuthToken(_authToken);

      // Save token
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', _authToken!);

      // Load user profile
      await _loadUserProfile();

      return true;
    } catch (e) {
      print('Login error: $e');
      return false;
    }
  }

  // Register new user
  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      // In production, call your actual API
      // final response = await _apiService.post('auth/register', {
      //   'name': name,
      //   'email': email,
      //   'password': password,
      // });

      // Mock successful registration
      await Future.delayed(Duration(seconds: 1));

      _authToken = 'mock_token_${DateTime.now().millisecondsSinceEpoch}';
      _apiService.setAuthToken(_authToken);

      // Save token
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', _authToken!);

      // Create mock user
      _currentUser = _createMockUser(name, email);
      _userStreamController.add(_currentUser);

      return true;
    } catch (e) {
      print('Registration error: $e');
      return false;
    }
  }

  // Login with Google
  Future<bool> loginWithGoogle() async {
    try {
      // Implement Google Sign-In here
      // You would use google_sign_in package

      await Future.delayed(Duration(seconds: 1));

      _authToken = 'google_token_${DateTime.now().millisecondsSinceEpoch}';
      _apiService.setAuthToken(_authToken);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', _authToken!);

      await _loadUserProfile();

      return true;
    } catch (e) {
      print('Google login error: $e');
      return false;
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      // Call logout API if needed
      // await _apiService.post('auth/logout', {});

      _authToken = null;
      _currentUser = null;
      _apiService.setAuthToken(null);

      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('auth_token');

      _userStreamController.add(null);
    } catch (e) {
      print('Logout error: $e');
    }
  }

  // Load user profile
  Future<void> _loadUserProfile() async {
    try {
      // In production, call your actual API
      // final response = await _apiService.get('user/profile');
      // _currentUser = User.fromJson(response['user']);

      // Mock user data
      await Future.delayed(Duration(milliseconds: 500));
      _currentUser = _createMockUser('John Doe', 'john.doe@example.com');
      _userStreamController.add(_currentUser);
    } catch (e) {
      print('Load profile error: $e');
    }
  }

  // Update user profile
  Future<bool> updateProfile({
    String? name,
    String? photoUrl,
  }) async {
    try {
      if (_currentUser == null) return false;

      // In production, call your actual API
      // final response = await _apiService.put('user/profile', {
      //   if (name != null) 'name': name,
      //   if (photoUrl != null) 'photoUrl': photoUrl,
      // });

      await Future.delayed(Duration(milliseconds: 500));

      _currentUser = _currentUser!.copyWith(
        name: name ?? _currentUser!.name,
        photoUrl: photoUrl ?? _currentUser!.photoUrl,
      );

      _userStreamController.add(_currentUser);

      return true;
    } catch (e) {
      print('Update profile error: $e');
      return false;
    }
  }

  // Update user preferences
  Future<bool> updatePreferences(UserPreferences preferences) async {
    try {
      if (_currentUser == null) return false;

      // In production, call your actual API
      // await _apiService.put('user/preferences', preferences.toJson());

      await Future.delayed(Duration(milliseconds: 300));

      _currentUser = _currentUser!.copyWith(preferences: preferences);
      _userStreamController.add(_currentUser);

      return true;
    } catch (e) {
      print('Update preferences error: $e');
      return false;
    }
  }

  // Change password
  Future<bool> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      // In production, call your actual API
      // await _apiService.post('auth/change-password', {
      //   'currentPassword': currentPassword,
      //   'newPassword': newPassword,
      // });

      await Future.delayed(Duration(seconds: 1));
      return true;
    } catch (e) {
      print('Change password error: $e');
      return false;
    }
  }

  // Reset password
  Future<bool> resetPassword(String email) async {
    try {
      // In production, call your actual API
      // await _apiService.post('auth/reset-password', {
      //   'email': email,
      // });

      await Future.delayed(Duration(seconds: 1));
      return true;
    } catch (e) {
      print('Reset password error: $e');
      return false;
    }
  }

  // Verify email
  Future<bool> verifyEmail(String code) async {
    try {
      // In production, call your actual API
      // await _apiService.post('auth/verify-email', {
      //   'code': code,
      // });

      await Future.delayed(Duration(milliseconds: 500));
      return true;
    } catch (e) {
      print('Verify email error: $e');
      return false;
    }
  }

  // Create mock user
  User _createMockUser(String name, String email) {
    final now = DateTime.now();
    return User(
      id: 'user_${now.millisecondsSinceEpoch}',
      name: name,
      email: email,
      createdAt: now,
      lastLoginAt: now,
      preferences: UserPreferences(),
      emailAccounts: [
        EmailAccount(
          id: 'account_1',
          email: email,
          provider: 'gmail',
          isPrimary: true,
          connectedAt: now,
        ),
      ],
      stats: UserStats(),
      isPremium: false,
    );
  }

  // Dispose
  void dispose() {
    _userStreamController.close();
  }
}
