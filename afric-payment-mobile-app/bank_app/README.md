# AfricBank - Modern Banking Mobile Application

[![Flutter Version](https://img.shields.io/badge/Flutter-3.22.0+-blue.svg)](https://flutter.dev)
[![Dart Version](https://img.shields.io/badge/Dart-3.6.0+-blue.svg)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

A professional, secure, and user-friendly banking mobile application built with Flutter, featuring modern UI/UX design, comprehensive security measures, and essential banking functionalities.

## 📱 Screenshots

> Add screenshots of your app here

## ✨ Features

### 🔐 Authentication & Security
- **Multi-factor Authentication** - Email/Password + OTP verification
- **Biometric Authentication** - Fingerprint and Face ID support
- **Secure PIN** - Encrypted PIN storage and verification
- **Account Lockout Protection** - Prevents brute force attacks
- **Secure Storage** - Encrypted local data storage

### 💰 Account Management
- **Multiple Account Types** - Savings, Current, Business, Student, Premium
- **Real-time Balance** - Live account balance updates
- **Account Overview** - Comprehensive account information
- **Balance Visibility Toggle** - Privacy control for sensitive information
- **Account Statements** - Detailed transaction history

### 💸 Transfers & Payments
- **Bank Transfers** - Internal and external bank transfers
- **QR Code Payments** - Quick payments using QR codes
- **Phone Number Transfers** - Transfer using mobile numbers
- **Beneficiary Management** - Save and manage frequent recipients
- **Scheduled Transfers** - Recurring transfer setup
- **Bill Payments** - Utility and service bill payments

### 💳 Card Management
- **Multiple Card Support** - Debit, Credit, and Prepaid cards
- **Card Controls** - Block/Unblock, Enable/Disable features
- **Card Ordering** - Request new cards
- **PIN Management** - Change card PIN securely
- **Spending Controls** - Transaction limits and restrictions

### 📊 Transaction Management
- **Transaction History** - Detailed transaction records
- **Transaction Categories** - Organized spending categories
- **Transaction Search** - Find specific transactions
- **Export Statements** - Download transaction reports
- **Real-time Notifications** - Instant transaction alerts

### 🛡️ Security Features
- **End-to-End Encryption** - All data transmission encrypted
- **Secure API Communication** - HTTPS with certificate pinning
- **Device Binding** - Device-specific security tokens
- **Session Management** - Automatic session timeout
- **Audit Logs** - Security event logging

## 🏗️ Architecture

This application follows **Clean Architecture** principles with clear separation of concerns:

```
lib/
├── core/
│   ├── constants/           # App constants and configuration
│   ├── theme/              # App theming and styling
│   ├── utils/              # Utility functions
│   └── errors/             # Error handling
├── models/                 # Data models and entities
├── services/               # Business logic and API services
├── screens/                # UI screens and pages
│   ├── auth/              # Authentication screens
│   ├── dashboard/         # Main dashboard
│   ├── accounts/          # Account management
│   ├── transfers/         # Money transfer features
│   ├── cards/             # Card management
│   └── profile/           # User profile and settings
├── widgets/                # Reusable UI components
└── main.dart              # App entry point
```

### Key Design Patterns
- **Repository Pattern** - Data layer abstraction
- **Provider/Riverpod** - State management
- **Dependency Injection** - Service locator pattern
- **Factory Pattern** - Object creation
- **Observer Pattern** - Event handling

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.22.0 or higher
- Dart SDK 3.6.0 or higher
- Android Studio / VS Code with Flutter extensions
- iOS Simulator / Android Emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/your-username/afric-payment-mobile-app.git
   cd bank_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code (if needed)**
   ```bash
   flutter packages pub run build_runner build
   ```

4. **Run the application**
   ```bash
   flutter run
   ```

### Environment Setup

Create a `.env` file in the root directory:
```env
API_BASE_URL=https://api.africbank.com/v1
API_KEY=your_api_key_here
ENCRYPTION_KEY=your_encryption_key_here
```

## 🔧 Configuration

### Android Configuration

1. **Permissions** - Add to `android/app/src/main/AndroidManifest.xml`:
   ```xml
   <uses-permission android:name="android.permission.INTERNET" />
   <uses-permission android:name="android.permission.USE_FINGERPRINT" />
   <uses-permission android:name="android.permission.USE_BIOMETRIC" />
   <uses-permission android:name="android.permission.CAMERA" />
   ```

2. **Biometric Authentication** - Ensure minimum SDK version is 23

### iOS Configuration

1. **Permissions** - Add to `ios/Runner/Info.plist`:
   ```xml
   <key>NSFaceIDUsageDescription</key>
   <string>Use Face ID to authenticate quickly and securely</string>
   <key>NSCameraUsageDescription</key>
   <string>Camera access is needed for QR code scanning</string>
   ```

2. **iOS Deployment Target** - Set minimum version to iOS 12.0

## 🧪 Testing

### Demo Credentials
For testing purposes, use these demo credentials:
- **Email**: demo@africbank.com
- **Password**: password123
- **OTP Code**: 123456

### Running Tests
```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage

# Run integration tests
flutter drive --target=test_driver/app.dart
```

## 📱 Supported Platforms

- ✅ **Android** (API level 21+)
- ✅ **iOS** (iOS 12.0+)
- 🔄 **Web** (In development)

## 🔒 Security Measures

### Data Protection
- **AES-256 Encryption** for sensitive data
- **Secure Storage** using platform keychain
- **Certificate Pinning** for API communications
- **Obfuscated Code** for production builds

### Authentication Security
- **Password Hashing** using SHA-256
- **Biometric Integration** with platform APIs
- **Session Tokens** with expiration
- **Device Fingerprinting** for fraud detection

### Compliance
- **PCI DSS** compliance ready
- **GDPR** compliant data handling
- **SOX** audit trail support
- **Local Banking Regulations** adherence

## 🚢 Deployment

### Build for Production

1. **Android APK/AAB**
   ```bash
   flutter build apk --release
   flutter build appbundle --release
   ```

2. **iOS IPA**
   ```bash
   flutter build ipa --release
   ```

### Environment Variables
- Set production API endpoints
- Configure encryption keys
- Update app signing certificates
- Enable crash reporting

## 📋 API Integration

### Base Configuration
```dart
class ApiConfig {
  static const String baseUrl = 'https://api.africbank.com/v1';
  static const Duration timeout = Duration(seconds: 30);
  static const Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
}
```

### Endpoints
- `POST /auth/login` - User authentication
- `POST /auth/register` - User registration
- `GET /accounts` - Fetch user accounts
- `GET /transactions` - Fetch transaction history
- `POST /transfers` - Create money transfer
- `GET /cards` - Fetch user cards

## 🎨 UI/UX Design System

### Color Palette
- **Primary**: #1B4332 (Forest Green)
- **Secondary**: #52B788 (Light Green)
- **Success**: #52B788
- **Warning**: #FFB020
- **Error**: #DC3545

### Typography
- **Font Family**: Inter (Google Fonts)
- **Heading**: 600-700 weight
- **Body**: 400-500 weight
- **Caption**: 400 weight

### Components
- **Custom Buttons** with variants
- **Custom Text Fields** with validation
- **Animated Cards** with smooth transitions
- **Responsive Layouts** for all screen sizes

## 🔧 State Management

Using **Riverpod** for efficient state management:

```dart
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

final accountsProvider = FutureProvider<List<Account>>((ref) {
  return AccountService.getAccounts();
});
```

## 🧩 Key Dependencies

### Core Dependencies
- `flutter_riverpod` - State management
- `go_router` - Navigation
- `dio` - HTTP client
- `flutter_secure_storage` - Secure data storage

### UI Dependencies
- `google_fonts` - Typography
- `flutter_animate` - Smooth animations
- `pin_code_fields` - PIN input
- `shimmer` - Loading states

### Security Dependencies
- `local_auth` - Biometric authentication
- `crypto` - Encryption utilities
- `flutter_keychain` - Keychain access

## 📚 Documentation

### Code Documentation
- All public APIs are documented
- Complex business logic includes inline comments
- Architecture decisions documented in `/docs`

### API Documentation
- Swagger/OpenAPI specification available
- Authentication flow documented
- Error codes and responses defined

## 🤝 Contributing

### Development Workflow
1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Follow coding standards and run tests
4. Commit changes (`git commit -m 'Add amazing feature'`)
5. Push to branch (`git push origin feature/amazing-feature`)
6. Open a Pull Request

### Coding Standards
- **Dart Analysis** - Follow official Dart style guide
- **Linting** - Use `flutter_lints` package
- **Testing** - Minimum 80% code coverage
- **Documentation** - Document all public APIs

### Pull Request Guidelines
- Clear description of changes
- Include screenshots for UI changes
- Update documentation if needed
- Ensure all tests pass
- Follow conventional commit format

## 🐛 Bug Reports & Feature Requests

### Bug Reports
Please include:
- Device information (OS version, model)
- App version
- Steps to reproduce
- Expected vs actual behavior
- Screenshots/logs if applicable

### Feature Requests
Please provide:
- Clear feature description
- Use case and business justification
- Acceptance criteria
- Mockups/wireframes if available

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 📞 Support

### Contact Information
- **Email**: support@africbank.com
- **Phone**: +234-800-AFRIC-BANK
- **Website**: https://africbank.com

### Support Hours
- Monday - Friday: 9:00 AM - 6:00 PM WAT
- Saturday: 10:00 AM - 4:00 PM WAT
- Sunday: Emergency support only

## 🏆 Acknowledgments

### Development Team
- **Lead Developer**: [Your Name]
- **UI/UX Designer**: [Designer Name]
- **Backend Developer**: [Backend Dev Name]
- **QA Engineer**: [QA Name]

### Third-party Libraries
Thanks to the amazing Flutter community and the developers of the packages used in this project.

### Special Thanks
- Flutter team for the excellent framework
- Material Design for design inspiration
- Open source contributors

---

**Built with ❤️ using Flutter**

For more information about Flutter development, visit the [Flutter documentation](https://docs.flutter.dev/).
