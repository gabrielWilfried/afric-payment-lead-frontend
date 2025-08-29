import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_constants.dart';
import '../../services/auth_service.dart';
import '../../widgets/custom_button.dart';
import '../dashboard/main_dashboard.dart';

class PinSetupScreen extends StatefulWidget {
  const PinSetupScreen({super.key});

  @override
  State<PinSetupScreen> createState() => _PinSetupScreenState();
}

class _PinSetupScreenState extends State<PinSetupScreen> {
  final _pinController = TextEditingController();
  final _confirmPinController = TextEditingController();
  
  bool _isLoading = false;
  bool _isConfirmStep = false;
  String _firstPin = '';

  Future<void> _setPin() async {
    if (!_isConfirmStep) {
      // First step: Set PIN
      if (_pinController.text.length != AppConstants.pinLength) {
        _showErrorSnackBar('Please enter a ${AppConstants.pinLength}-digit PIN');
        return;
      }
      
      setState(() {
        _firstPin = _pinController.text;
        _isConfirmStep = true;
        _pinController.clear();
      });
    } else {
      // Second step: Confirm PIN
      if (_pinController.text.length != AppConstants.pinLength) {
        _showErrorSnackBar('Please enter the complete PIN');
        return;
      }
      
      if (_pinController.text != _firstPin) {
        _showErrorSnackBar('PINs do not match. Please try again.');
        _pinController.clear();
        return;
      }
      
      setState(() => _isLoading = true);
      
      final success = await AuthService.setPin(_firstPin);
      
      setState(() => _isLoading = false);
      
      if (success) {
        _showSuccessSnackBar('PIN set successfully');
        
        // Check if biometric is available and offer to enable it
        final biometricAvailable = await AuthService.isBiometricAvailable();
        if (biometricAvailable) {
          _showBiometricDialog();
        } else {
          _navigateToHome();
        }
      } else {
        _showErrorSnackBar('Failed to set PIN. Please try again.');
      }
    }
  }

  void _showBiometricDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Enable Biometric Authentication'),
        content: const Text(
          'Would you like to enable biometric authentication for faster and more secure access to your account?',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _navigateToHome();
            },
            child: const Text('Skip'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.of(context).pop();
              await AuthService.setBiometricEnabled(true);
              _navigateToHome();
            },
            child: const Text('Enable'),
          ),
        ],
      ),
    );
  }

  void _navigateToHome() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const MainDashboard()),
    );
  }

  void _goBack() {
    if (_isConfirmStep) {
      setState(() {
        _isConfirmStep = false;
        _firstPin = '';
        _pinController.clear();
      });
    } else {
      Navigator.of(context).pop();
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.errorColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.successColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  void dispose() {
    _pinController.dispose();
    _confirmPinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isConfirmStep ? 'Confirm PIN' : 'Set PIN'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppTheme.textPrimaryColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: _goBack,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.largePadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              
              // Icon
              Center(
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.pin_outlined,
                    size: 40,
                    color: AppTheme.primaryColor,
                  ),
                ),
              ).animate().scale(
                duration: 600.ms,
                curve: Curves.elasticOut,
              ),
              
              const SizedBox(height: 32),
              
              // Title
              Text(
                _isConfirmStep ? 'Confirm Your PIN' : 'Create Your PIN',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ).animate().fadeIn(
                delay: 200.ms,
                duration: 600.ms,
              ).slideY(begin: 0.3, end: 0),
              
              const SizedBox(height: 16),
              
              // Description
              Text(
                _isConfirmStep
                    ? 'Re-enter your PIN to confirm'
                    : 'Create a ${AppConstants.pinLength}-digit PIN for secure access',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppTheme.textSecondaryColor,
                ),
                textAlign: TextAlign.center,
              ).animate().fadeIn(delay: 400.ms),
              
              const SizedBox(height: 60),
              
              // PIN Input
              PinCodeTextField(
                appContext: context,
                length: AppConstants.pinLength,
                controller: _pinController,
                keyboardType: TextInputType.number,
                obscureText: true,
                animationType: AnimationType.fade,
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(12),
                  fieldHeight: 60,
                  fieldWidth: 50,
                  activeColor: AppTheme.primaryColor,
                  inactiveColor: AppTheme.dividerColor,
                  selectedColor: AppTheme.primaryColor,
                  activeFillColor: AppTheme.backgroundColor,
                  inactiveFillColor: AppTheme.backgroundColor,
                  selectedFillColor: AppTheme.backgroundColor,
                ),
                enableActiveFill: true,
                onCompleted: (value) => _setPin(),
                onChanged: (value) {},
              ).animate().fadeIn(
                delay: 600.ms,
                duration: 600.ms,
              ).slideY(begin: 0.3, end: 0),
              
              const SizedBox(height: 40),
              
              // Set PIN Button
              CustomButton(
                text: _isConfirmStep ? 'Confirm PIN' : 'Set PIN',
                onPressed: _pinController.text.length == AppConstants.pinLength ? _setPin : null,
                isLoading: _isLoading,
              ).animate().fadeIn(
                delay: 800.ms,
                duration: 600.ms,
              ),
              
              const Spacer(),
              
              // Security Info
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.primaryColor.withOpacity(0.2)),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.security,
                      color: AppTheme.primaryColor,
                      size: 20,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Your PIN is encrypted and stored securely. It will be required for transactions and sensitive operations.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.primaryColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 1000.ms),
            ],
          ),
        ),
      ),
    );
  }
}
