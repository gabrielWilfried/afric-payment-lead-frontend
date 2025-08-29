class AppConstants {
  // App Information
  static const String appName = 'AfricBank';
  static const String appVersion = '1.0.0';
  static const String supportEmail = 'support@africbank.com';
  static const String supportPhone = '+234-800-AFRIC-BANK';

  // API Configuration
  static const String baseUrl = 'https://api.africbank.com/v1';
  static const String apiKey = 'your_api_key_here';
  static const Duration timeoutDuration = Duration(seconds: 30);

  // Security
  static const int maxLoginAttempts = 3;
  static const Duration lockoutDuration = Duration(minutes: 15);
  static const int pinLength = 6;
  static const int otpLength = 6;
  static const Duration otpValidityDuration = Duration(minutes: 5);

  // Transaction Limits
  static const double dailyTransferLimit = 1000000.0; // 1M
  static const double singleTransferLimit = 500000.0; // 500K
  static const double dailyWithdrawalLimit = 200000.0; // 200K
  static const double singleWithdrawalLimit = 50000.0; // 50K

  // Currencies
  static const String defaultCurrency = 'NGN';
  static const List<String> supportedCurrencies = ['NGN', 'USD', 'EUR', 'GBP'];

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double defaultBorderRadius = 12.0;
  static const double smallBorderRadius = 8.0;
  static const double largeBorderRadius = 20.0;

  // Animation Durations
  static const Duration fastAnimation = Duration(milliseconds: 200);
  static const Duration normalAnimation = Duration(milliseconds: 300);
  static const Duration slowAnimation = Duration(milliseconds: 500);

  // Storage Keys
  static const String userTokenKey = 'user_token';
  static const String userIdKey = 'user_id';
  static const String pinKey = 'user_pin';
  static const String biometricKey = 'biometric_enabled';
  static const String themeKey = 'app_theme';
  static const String languageKey = 'app_language';

  // Feature Flags
  static const bool enableBiometrics = true;
  static const bool enableQRPayments = true;
  static const bool enableCardless = true;
  static const bool enableInternationalTransfers = true;

  // Regular Expressions
  static const String emailRegex = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
  static const String phoneRegex = r'^\+?[1-9]\d{1,14}$';
  static const String accountNumberRegex = r'^\d{10}$';
  static const String cardNumberRegex = r'^\d{13,19}$';
  static const String cvvRegex = r'^\d{3,4}$';
  
  // Error Messages
  static const String networkErrorMessage = 'Please check your internet connection and try again';
  static const String serverErrorMessage = 'Server error occurred. Please try again later';
  static const String authErrorMessage = 'Authentication failed. Please login again';
  static const String validationErrorMessage = 'Please check your input and try again';
  static const String insufficientFundsMessage = 'Insufficient funds in your account';
  static const String dailyLimitExceededMessage = 'Daily transaction limit exceeded';
}
