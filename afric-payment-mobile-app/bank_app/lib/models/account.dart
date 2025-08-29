import 'package:json_annotation/json_annotation.dart';
import 'package:decimal/decimal.dart';

part 'account.g.dart';

enum AccountType {
  savings,
  checking,
  business,
  student,
  premium
}

enum AccountStatus {
  active,
  suspended,
  closed,
  pending
}

@JsonSerializable()
class Account {
  final String id;
  final String accountNumber;
  final String accountName;
  final AccountType accountType;
  final AccountStatus status;
  final Decimal balance;
  final Decimal availableBalance;
  final String currency;
  final String bankCode;
  final String sortCode;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isPrimary;

  Account({
    required this.id,
    required this.accountNumber,
    required this.accountName,
    required this.accountType,
    required this.status,
    required this.balance,
    required this.availableBalance,
    required this.currency,
    required this.bankCode,
    required this.sortCode,
    required this.createdAt,
    required this.updatedAt,
    this.isPrimary = false,
  });

  String get formattedBalance => '$currency ${balance.toStringAsFixed(2)}';
  String get formattedAvailableBalance => '$currency ${availableBalance.toStringAsFixed(2)}';
  
  String get accountTypeDisplay {
    switch (accountType) {
      case AccountType.savings:
        return 'Savings Account';
      case AccountType.checking:
        return 'Checking Account';
      case AccountType.business:
        return 'Business Account';
      case AccountType.student:
        return 'Student Account';
      case AccountType.premium:
        return 'Premium Account';
    }
  }

  String get statusDisplay {
    switch (status) {
      case AccountStatus.active:
        return 'Active';
      case AccountStatus.suspended:
        return 'Suspended';
      case AccountStatus.closed:
        return 'Closed';
      case AccountStatus.pending:
        return 'Pending';
    }
  }

  bool get isActive => status == AccountStatus.active;

  factory Account.fromJson(Map<String, dynamic> json) => _$AccountFromJson(json);
  Map<String, dynamic> toJson() => _$AccountToJson(this);

  Account copyWith({
    String? id,
    String? accountNumber,
    String? accountName,
    AccountType? accountType,
    AccountStatus? status,
    Decimal? balance,
    Decimal? availableBalance,
    String? currency,
    String? bankCode,
    String? sortCode,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isPrimary,
  }) {
    return Account(
      id: id ?? this.id,
      accountNumber: accountNumber ?? this.accountNumber,
      accountName: accountName ?? this.accountName,
      accountType: accountType ?? this.accountType,
      status: status ?? this.status,
      balance: balance ?? this.balance,
      availableBalance: availableBalance ?? this.availableBalance,
      currency: currency ?? this.currency,
      bankCode: bankCode ?? this.bankCode,
      sortCode: sortCode ?? this.sortCode,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isPrimary: isPrimary ?? this.isPrimary,
    );
  }
}
