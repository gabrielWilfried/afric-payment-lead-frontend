import 'package:json_annotation/json_annotation.dart';

part 'beneficiary.g.dart';

enum BeneficiaryType {
  internal,
  external,
  international
}

@JsonSerializable()
class Beneficiary {
  final String id;
  final String name;
  final String accountNumber;
  final String bankName;
  final String bankCode;
  final String? sortCode;
  final String? swiftCode;
  final BeneficiaryType type;
  final String? nickname;
  final String? email;
  final String? phoneNumber;
  final bool isFavorite;
  final DateTime createdAt;
  final DateTime updatedAt;

  Beneficiary({
    required this.id,
    required this.name,
    required this.accountNumber,
    required this.bankName,
    required this.bankCode,
    this.sortCode,
    this.swiftCode,
    required this.type,
    this.nickname,
    this.email,
    this.phoneNumber,
    this.isFavorite = false,
    required this.createdAt,
    required this.updatedAt,
  });

  String get displayName => nickname?.isNotEmpty == true ? nickname! : name;

  String get typeDisplay {
    switch (type) {
      case BeneficiaryType.internal:
        return 'Internal Transfer';
      case BeneficiaryType.external:
        return 'External Transfer';
      case BeneficiaryType.international:
        return 'International Transfer';
    }
  }

  String get maskedAccountNumber {
    if (accountNumber.length >= 8) {
      return '****${accountNumber.substring(accountNumber.length - 4)}';
    }
    return accountNumber;
  }

  factory Beneficiary.fromJson(Map<String, dynamic> json) => _$BeneficiaryFromJson(json);
  Map<String, dynamic> toJson() => _$BeneficiaryToJson(this);

  Beneficiary copyWith({
    String? id,
    String? name,
    String? accountNumber,
    String? bankName,
    String? bankCode,
    String? sortCode,
    String? swiftCode,
    BeneficiaryType? type,
    String? nickname,
    String? email,
    String? phoneNumber,
    bool? isFavorite,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Beneficiary(
      id: id ?? this.id,
      name: name ?? this.name,
      accountNumber: accountNumber ?? this.accountNumber,
      bankName: bankName ?? this.bankName,
      bankCode: bankCode ?? this.bankCode,
      sortCode: sortCode ?? this.sortCode,
      swiftCode: swiftCode ?? this.swiftCode,
      type: type ?? this.type,
      nickname: nickname ?? this.nickname,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      isFavorite: isFavorite ?? this.isFavorite,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
