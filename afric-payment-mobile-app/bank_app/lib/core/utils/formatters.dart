import 'package:intl/intl.dart';
import 'package:decimal/decimal.dart';

class Formatters {
  // Currency formatters
  static final NumberFormat _currencyFormatter = NumberFormat.currency(
    locale: 'en_NG',
    symbol: '₦',
    decimalDigits: 2,
  );

  static final NumberFormat _compactCurrencyFormatter = NumberFormat.compactCurrency(
    locale: 'en_NG',
    symbol: '₦',
    decimalDigits: 1,
  );

  // Date formatters
  static final DateFormat _shortDateFormatter = DateFormat('MMM dd, yyyy');
  static final DateFormat _longDateFormatter = DateFormat('MMMM dd, yyyy');
  static final DateFormat _dateTimeFormatter = DateFormat('MMM dd, yyyy - hh:mm a');
  static final DateFormat _timeFormatter = DateFormat('hh:mm a');
  static final DateFormat _dayMonthFormatter = DateFormat('dd MMM');

  // Format currency
  static String formatCurrency(double amount, {String? currency}) {
    if (currency != null && currency != 'NGN') {
      return NumberFormat.currency(symbol: '$currency ').format(amount);
    }
    return _currencyFormatter.format(amount);
  }

  static String formatCurrencyDecimal(Decimal amount, {String? currency}) {
    return formatCurrency(amount.toDouble(), currency: currency);
  }

  // Format compact currency (e.g., ₦1.2K, ₦1.5M)
  static String formatCompactCurrency(double amount) {
    return _compactCurrencyFormatter.format(amount);
  }

  // Format card number with spaces
  static String formatCardNumber(String cardNumber) {
    final clean = cardNumber.replaceAll(RegExp(r'\s+'), '');
    final buffer = StringBuffer();
    
    for (int i = 0; i < clean.length; i++) {
      if (i > 0 && i % 4 == 0) {
        buffer.write(' ');
      }
      buffer.write(clean[i]);
    }
    
    return buffer.toString();
  }

  // Format phone number
  static String formatPhoneNumber(String phoneNumber) {
    final clean = phoneNumber.replaceAll(RegExp(r'[^\d+]'), '');
    
    if (clean.startsWith('+234')) {
      // Nigerian number
      if (clean.length == 14) {
        return '${clean.substring(0, 4)} ${clean.substring(4, 7)} ${clean.substring(7, 10)} ${clean.substring(10)}';
      }
    }
    
    return clean;
  }

  // Format account number with spaces
  static String formatAccountNumber(String accountNumber) {
    if (accountNumber.length == 10) {
      return '${accountNumber.substring(0, 3)} ${accountNumber.substring(3, 6)} ${accountNumber.substring(6)}';
    }
    return accountNumber;
  }

  // Date formatting
  static String formatShortDate(DateTime date) {
    return _shortDateFormatter.format(date);
  }

  static String formatLongDate(DateTime date) {
    return _longDateFormatter.format(date);
  }

  static String formatDateTime(DateTime dateTime) {
    return _dateTimeFormatter.format(dateTime);
  }

  static String formatTime(DateTime dateTime) {
    return _timeFormatter.format(dateTime);
  }

  static String formatDayMonth(DateTime date) {
    return _dayMonthFormatter.format(date);
  }

  // Relative time formatting
  static String formatRelativeTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return '${weeks}w ago';
    } else if (difference.inDays < 365) {
      final months = (difference.inDays / 30).floor();
      return '${months}mo ago';
    } else {
      final years = (difference.inDays / 365).floor();
      return '${years}y ago';
    }
  }

  // Format file size
  static String formatFileSize(int bytes) {
    const units = ['B', 'KB', 'MB', 'GB'];
    int unitIndex = 0;
    double size = bytes.toDouble();

    while (size >= 1024 && unitIndex < units.length - 1) {
      size /= 1024;
      unitIndex++;
    }

    return '${size.toStringAsFixed(size == size.roundToDouble() ? 0 : 1)} ${units[unitIndex]}';
  }

  // Format percentage
  static String formatPercentage(double value, {int decimalPlaces = 1}) {
    return '${(value * 100).toStringAsFixed(decimalPlaces)}%';
  }

  // Format transaction reference
  static String formatTransactionReference(String reference) {
    if (reference.length <= 12) return reference;
    
    return '${reference.substring(0, 6)}...${reference.substring(reference.length - 6)}';
  }

  // Format duration (e.g., for transfer processing time)
  static String formatDuration(Duration duration) {
    if (duration.inDays > 0) {
      return '${duration.inDays}d ${duration.inHours % 24}h';
    } else if (duration.inHours > 0) {
      return '${duration.inHours}h ${duration.inMinutes % 60}m';
    } else if (duration.inMinutes > 0) {
      return '${duration.inMinutes}m';
    } else {
      return '${duration.inSeconds}s';
    }
  }

  // Capitalize first letter
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  // Truncate text with ellipsis
  static String truncateText(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  // Format initials from name
  static String formatInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.isEmpty) return '';
    
    if (parts.length == 1) {
      return parts[0].substring(0, 1).toUpperCase();
    }
    
    return '${parts[0].substring(0, 1)}${parts[1].substring(0, 1)}'.toUpperCase();
  }

  // Format mask for sensitive data
  static String maskSensitiveData(String data, {int visibleChars = 4}) {
    if (data.length <= visibleChars) return data;
    
    final visiblePart = data.substring(data.length - visibleChars);
    final maskLength = data.length - visibleChars;
    final mask = '*' * maskLength;
    
    return mask + visiblePart;
  }

  // Parse and format input currency
  static String formatInputCurrency(String input) {
    // Remove all non-digit characters except decimal point
    final cleaned = input.replaceAll(RegExp(r'[^\d.]'), '');
    
    if (cleaned.isEmpty) return '';
    
    final parts = cleaned.split('.');
    if (parts.length > 2) {
      // Multiple decimal points, keep only the first two parts
      return '${parts[0]}.${parts[1]}';
    }
    
    if (parts.length == 2 && parts[1].length > 2) {
      // Limit decimal places to 2
      return '${parts[0]}.${parts[1].substring(0, 2)}';
    }
    
    return cleaned;
  }
}
