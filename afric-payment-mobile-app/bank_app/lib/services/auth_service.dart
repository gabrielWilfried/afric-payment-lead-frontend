import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';
import 'package:crypto/crypto.dart';
import '../models/user.dart';
import '../core/constants/app_constants.dart';

class AuthService {
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  static final _localAuth = LocalAuthentication();

  // Authentication State
  static User? _currentUser;
  static String? _authToken;
  static int _loginAttempts = 0;
  static DateTime? _lockoutUntil;

  // Getters
  static User? get currentUser => _currentUser;
  static String? get authToken => _authToken;
  static bool get isAuthenticated => _currentUser != null && _authToken != null;
  static bool get isLockedOut => _lockoutUntil != null && DateTime.now().isBefore(_lockoutUntil!);

  // Initialize service
  static Future<void> initialize() async {
    await _loadStoredAuth();
  }

  // Load stored authentication data
  static Future<void> _loadStoredAuth() async {
    try {
      final token = await _storage.read(key: AppConstants.userTokenKey);
      final userJson = await _storage.read(key: AppConstants.userIdKey);
      
      if (token != null && userJson != null) {
        _authToken = token;
        _currentUser = User.fromJson(jsonDecode(userJson));
      }
    } catch (e) {
      // Clear invalid stored data
      await clearAuth();
    }
  }

  // Store authentication data securely
  static Future<void> _storeAuth(User user, String token) async {
    await _storage.write(key: AppConstants.userTokenKey, value: token);
    await _storage.write(key: AppConstants.userIdKey, value: jsonEncode(user.toJson()));
    _currentUser = user;
    _authToken = token;
  }

  // Login with email and password
  static Future<LoginResult> login(String email, String password) async {
    if (isLockedOut) {
      return LoginResult.failure('Account locked due to too many failed attempts. Try again later.');
    }

    try {
      // TODO: Replace with actual API call
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));
      
      // Mock successful login for demo
      if (email == 'demo@africbank.com' && password == 'password123') {
        final user = User(
          id: '1',
          firstName: 'Demo',
          lastName: 'User',
          email: email,
          phoneNumber: '+234801234567',
          dateOfBirth: DateTime(1990, 1, 1),
          address: '123 Demo Street',
          city: 'Lagos',
          country: 'Nigeria',
          isEmailVerified: true,
          isPhoneVerified: true,
          createdAt: DateTime.now().subtract(const Duration(days: 30)),
          updatedAt: DateTime.now(),
        );
        
        const token = 'demo_auth_token_12345';
        await _storeAuth(user, token);
        _loginAttempts = 0; // Reset attempts on successful login
        
        return LoginResult.success(user);
      } else {
        _loginAttempts++;
        if (_loginAttempts >= AppConstants.maxLoginAttempts) {
          _lockoutUntil = DateTime.now().add(AppConstants.lockoutDuration);
          return LoginResult.failure('Too many failed attempts. Account locked for ${AppConstants.lockoutDuration.inMinutes} minutes.');
        }
        return LoginResult.failure('Invalid email or password. ${AppConstants.maxLoginAttempts - _loginAttempts} attempts remaining.');
      }
    } catch (e) {
      return LoginResult.failure('Login failed. Please try again.');
    }
  }

  // Register new user
  static Future<RegisterResult> register({
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
    required String password,
    required DateTime dateOfBirth,
    required String address,
    required String city,
    required String country,
  }) async {
    try {
      // TODO: Replace with actual API call
      await Future.delayed(const Duration(seconds: 2));
      
      // Mock successful registration
      final user = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        firstName: firstName,
        lastName: lastName,
        email: email,
        phoneNumber: phoneNumber,
        dateOfBirth: dateOfBirth,
        address: address,
        city: city,
        country: country,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      
      return RegisterResult.success(user);
    } catch (e) {
      return RegisterResult.failure('Registration failed. Please try again.');
    }
  }

  // Verify PIN
  static Future<bool> verifyPin(String pin) async {
    try {
      final storedPin = await _storage.read(key: AppConstants.pinKey);
      final hashedPin = _hashPin(pin);
      return storedPin == hashedPin;
    } catch (e) {
      return false;
    }
  }

  // Set PIN
  static Future<bool> setPin(String pin) async {
    try {
      final hashedPin = _hashPin(pin);
      await _storage.write(key: AppConstants.pinKey, value: hashedPin);
      return true;
    } catch (e) {
      return false;
    }
  }

  // Hash PIN for secure storage
  static String _hashPin(String pin) {
    final bytes = utf8.encode(pin);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  // Check biometric availability
  static Future<bool> isBiometricAvailable() async {
    try {
      return await _localAuth.canCheckBiometrics;
    } catch (e) {
      return false;
    }
  }

  // Authenticate with biometrics
  static Future<bool> authenticateWithBiometric() async {
    try {
      if (!await isBiometricAvailable()) return false;
      
      return await _localAuth.authenticate(
        localizedReason: 'Authenticate to access your account',
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );
    } catch (e) {
      return false;
    }
  }

  // Enable/Disable biometric authentication
  static Future<bool> setBiometricEnabled(bool enabled) async {
    try {
      await _storage.write(key: AppConstants.biometricKey, value: enabled.toString());
      return true;
    } catch (e) {
      return false;
    }
  }

  // Check if biometric is enabled
  static Future<bool> isBiometricEnabled() async {
    try {
      final value = await _storage.read(key: AppConstants.biometricKey);
      return value == 'true';
    } catch (e) {
      return false;
    }
  }

  // Logout
  static Future<void> logout() async {
    await clearAuth();
  }

  // Clear authentication data
  static Future<void> clearAuth() async {
    await _storage.delete(key: AppConstants.userTokenKey);
    await _storage.delete(key: AppConstants.userIdKey);
    _currentUser = null;
    _authToken = null;
  }

  // Request password reset
  static Future<bool> requestPasswordReset(String email) async {
    try {
      // TODO: Replace with actual API call
      await Future.delayed(const Duration(seconds: 2));
      return true;
    } catch (e) {
      return false;
    }
  }

  // Verify OTP
  static Future<bool> verifyOtp(String otp) async {
    try {
      // TODO: Replace with actual API call
      await Future.delayed(const Duration(seconds: 1));
      return otp == '123456'; // Mock OTP
    } catch (e) {
      return false;
    }
  }

  // Send OTP
  static Future<bool> sendOtp(String phoneNumber) async {
    try {
      // TODO: Replace with actual API call
      await Future.delayed(const Duration(seconds: 1));
      return true;
    } catch (e) {
      return false;
    }
  }
}

// Result classes for type safety
class LoginResult {
  final bool isSuccess;
  final User? user;
  final String? error;

  LoginResult._(this.isSuccess, this.user, this.error);

  factory LoginResult.success(User user) => LoginResult._(true, user, null);
  factory LoginResult.failure(String error) => LoginResult._(false, null, error);
}

class RegisterResult {
  final bool isSuccess;
  final User? user;
  final String? error;

  RegisterResult._(this.isSuccess, this.user, this.error);

  factory RegisterResult.success(User user) => RegisterResult._(true, user, null);
  factory RegisterResult.failure(String error) => RegisterResult._(false, null, error);
}
