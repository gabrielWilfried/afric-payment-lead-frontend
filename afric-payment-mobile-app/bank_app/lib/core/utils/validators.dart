import '../constants/app_constants.dart';

class Validators {
  // Email validation
  static String? validateEmail(String? value) {
    if (value?.isEmpty ?? true) {
      return 'Email is required';
    }
    
    if (!RegExp(AppConstants.emailRegex).hasMatch(value!)) {
      return 'Please enter a valid email address';
    }
    
    return null;
  }

  // Phone number validation
  static String? validatePhoneNumber(String? value) {
    if (value?.isEmpty ?? true) {
      return 'Phone number is required';
    }
    
    if (!RegExp(AppConstants.phoneRegex).hasMatch(value!)) {
      return 'Please enter a valid phone number';
    }
    
    return null;
  }

  // Password validation
  static String? validatePassword(String? value) {
    if (value?.isEmpty ?? true) {
      return 'Password is required';
    }
    
    if (value!.length < 8) {
      return 'Password must be at least 8 characters long';
    }
    
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain at least one uppercase letter';
    }
    
    if (!value.contains(RegExp(r'[a-z]'))) {
      return 'Password must contain at least one lowercase letter';
    }
    
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain at least one number';
    }
    
    return null;
  }

  // Confirm password validation
  static String? validateConfirmPassword(String? value, String? originalPassword) {
    if (value?.isEmpty ?? true) {
      return 'Please confirm your password';
    }
    
    if (value != originalPassword) {
      return 'Passwords do not match';
    }
    
    return null;
  }

  // PIN validation
  static String? validatePin(String? value) {
    if (value?.isEmpty ?? true) {
      return 'PIN is required';
    }
    
    if (value!.length != AppConstants.pinLength) {
      return 'PIN must be ${AppConstants.pinLength} digits';
    }
    
    if (!RegExp(r'^\d+$').hasMatch(value)) {
      return 'PIN must contain only numbers';
    }
    
    return null;
  }

  // OTP validation
  static String? validateOtp(String? value) {
    if (value?.isEmpty ?? true) {
      return 'OTP is required';
    }
    
    if (value!.length != AppConstants.otpLength) {
      return 'OTP must be ${AppConstants.otpLength} digits';
    }
    
    if (!RegExp(r'^\d+$').hasMatch(value)) {
      return 'OTP must contain only numbers';
    }
    
    return null;
  }

  // Account number validation
  static String? validateAccountNumber(String? value) {
    if (value?.isEmpty ?? true) {
      return 'Account number is required';
    }
    
    if (!RegExp(AppConstants.accountNumberRegex).hasMatch(value!)) {
      return 'Please enter a valid 10-digit account number';
    }
    
    return null;
  }

  // Card number validation
  static String? validateCardNumber(String? value) {
    if (value?.isEmpty ?? true) {
      return 'Card number is required';
    }
    
    // Remove spaces and dashes
    final cleanValue = value!.replaceAll(RegExp(r'[\s-]'), '');
    
    if (!RegExp(AppConstants.cardNumberRegex).hasMatch(cleanValue)) {
      return 'Please enter a valid card number';
    }
    
    // Luhn algorithm validation
    if (!_isValidCardNumber(cleanValue)) {
      return 'Please enter a valid card number';
    }
    
    return null;
  }

  // CVV validation
  static String? validateCvv(String? value) {
    if (value?.isEmpty ?? true) {
      return 'CVV is required';
    }
    
    if (!RegExp(AppConstants.cvvRegex).hasMatch(value!)) {
      return 'Please enter a valid CVV';
    }
    
    return null;
  }

  // Amount validation
  static String? validateAmount(String? value, {double? minAmount, double? maxAmount}) {
    if (value?.isEmpty ?? true) {
      return 'Amount is required';
    }
    
    final amount = double.tryParse(value!);
    if (amount == null) {
      return 'Please enter a valid amount';
    }
    
    if (amount <= 0) {
      return 'Amount must be greater than zero';
    }
    
    if (minAmount != null && amount < minAmount) {
      return 'Minimum amount is ${minAmount.toStringAsFixed(2)}';
    }
    
    if (maxAmount != null && amount > maxAmount) {
      return 'Maximum amount is ${maxAmount.toStringAsFixed(2)}';
    }
    
    return null;
  }

  // Required field validation
  static String? validateRequired(String? value, String fieldName) {
    if (value?.trim().isEmpty ?? true) {
      return '$fieldName is required';
    }
    return null;
  }

  // Name validation
  static String? validateName(String? value, String fieldName) {
    if (value?.trim().isEmpty ?? true) {
      return '$fieldName is required';
    }
    
    if (value!.trim().length < 2) {
      return '$fieldName must be at least 2 characters';
    }
    
    if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
      return '$fieldName can only contain letters and spaces';
    }
    
    return null;
  }

  // Date validation
  static String? validateDate(DateTime? value, String fieldName) {
    if (value == null) {
      return '$fieldName is required';
    }
    
    return null;
  }

  // Age validation for date of birth
  static String? validateDateOfBirth(DateTime? value) {
    if (value == null) {
      return 'Date of birth is required';
    }
    
    final age = DateTime.now().difference(value).inDays ~/ 365;
    if (age < 18) {
      return 'You must be at least 18 years old';
    }
    
    if (age > 120) {
      return 'Please enter a valid date of birth';
    }
    
    return null;
  }

  // Luhn algorithm for card number validation
  static bool _isValidCardNumber(String cardNumber) {
    int sum = 0;
    bool isEven = false;
    
    for (int i = cardNumber.length - 1; i >= 0; i--) {
      int digit = int.parse(cardNumber[i]);
      
      if (isEven) {
        digit *= 2;
        if (digit > 9) {
          digit = digit ~/ 10 + digit % 10;
        }
      }
      
      sum += digit;
      isEven = !isEven;
    }
    
    return sum % 10 == 0;
  }

  // Transaction description validation
  static String? validateTransactionDescription(String? value) {
    if (value?.trim().isEmpty ?? true) {
      return 'Transaction description is required';
    }
    
    if (value!.trim().length < 3) {
      return 'Description must be at least 3 characters';
    }
    
    if (value.length > 100) {
      return 'Description cannot exceed 100 characters';
    }
    
    return null;
  }

  // Bank code validation
  static String? validateBankCode(String? value) {
    if (value?.isEmpty ?? true) {
      return 'Bank code is required';
    }
    
    if (value!.length != 3) {
      return 'Bank code must be 3 characters';
    }
    
    return null;
  }

  // Sort code validation
  static String? validateSortCode(String? value) {
    if (value?.isEmpty ?? true) {
      return 'Sort code is required';
    }
    
    if (!RegExp(r'^\d{6}$').hasMatch(value!)) {
      return 'Sort code must be 6 digits';
    }
    
    return null;
  }
}
