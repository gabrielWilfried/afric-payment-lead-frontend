import 'package:json_annotation/json_annotation.dart';
import 'package:decimal/decimal.dart';

part 'card.g.dart';

enum CardType {
  debit,
  credit,
  prepaid
}

enum CardStatus {
  active,
  blocked,
  expired,
  cancelled,
  pending
}

enum CardBrand {
  visa,
  mastercard,
  americanExpress,
  discover
}

@JsonSerializable()
class BankCard {
  final String id;
  final String cardNumber;
  final String cardHolderName;
  final String expiryDate;
  final String cvv;
  final CardType cardType;
  final CardStatus status;
  final CardBrand brand;
  final String accountId;
  final Decimal? creditLimit;
  final Decimal? availableCredit;
  final bool isContactless;
  final bool isOnlineEnabled;
  final bool isAtmEnabled;
  final bool isPosEnabled;
  final bool isInternationalEnabled;
  final DateTime issuedDate;
  final DateTime expiryDateTime;
  final String? nickname;

  BankCard({
    required this.id,
    required this.cardNumber,
    required this.cardHolderName,
    required this.expiryDate,
    required this.cvv,
    required this.cardType,
    required this.status,
    required this.brand,
    required this.accountId,
    this.creditLimit,
    this.availableCredit,
    this.isContactless = true,
    this.isOnlineEnabled = true,
    this.isAtmEnabled = true,
    this.isPosEnabled = true,
    this.isInternationalEnabled = false,
    required this.issuedDate,
    required this.expiryDateTime,
    this.nickname,
  });

  String get maskedCardNumber {
    if (cardNumber.length >= 16) {
      return '**** **** **** ${cardNumber.substring(12)}';
    }
    return cardNumber;
  }

  String get lastFourDigits {
    return cardNumber.length >= 4 ? cardNumber.substring(cardNumber.length - 4) : cardNumber;
  }

  String get typeDisplay {
    switch (cardType) {
      case CardType.debit:
        return 'Debit Card';
      case CardType.credit:
        return 'Credit Card';
      case CardType.prepaid:
        return 'Prepaid Card';
    }
  }

  String get statusDisplay {
    switch (status) {
      case CardStatus.active:
        return 'Active';
      case CardStatus.blocked:
        return 'Blocked';
      case CardStatus.expired:
        return 'Expired';
      case CardStatus.cancelled:
        return 'Cancelled';
      case CardStatus.pending:
        return 'Pending';
    }
  }

  String get brandDisplay {
    switch (brand) {
      case CardBrand.visa:
        return 'Visa';
      case CardBrand.mastercard:
        return 'Mastercard';
      case CardBrand.americanExpress:
        return 'American Express';
      case CardBrand.discover:
        return 'Discover';
    }
  }

  bool get isActive => status == CardStatus.active;
  bool get isExpired => DateTime.now().isAfter(expiryDateTime);
  bool get isExpiringSoon => expiryDateTime.difference(DateTime.now()).inDays <= 30;

  factory BankCard.fromJson(Map<String, dynamic> json) => _$BankCardFromJson(json);
  Map<String, dynamic> toJson() => _$BankCardToJson(this);

  BankCard copyWith({
    String? id,
    String? cardNumber,
    String? cardHolderName,
    String? expiryDate,
    String? cvv,
    CardType? cardType,
    CardStatus? status,
    CardBrand? brand,
    String? accountId,
    Decimal? creditLimit,
    Decimal? availableCredit,
    bool? isContactless,
    bool? isOnlineEnabled,
    bool? isAtmEnabled,
    bool? isPosEnabled,
    bool? isInternationalEnabled,
    DateTime? issuedDate,
    DateTime? expiryDateTime,
    String? nickname,
  }) {
    return BankCard(
      id: id ?? this.id,
      cardNumber: cardNumber ?? this.cardNumber,
      cardHolderName: cardHolderName ?? this.cardHolderName,
      expiryDate: expiryDate ?? this.expiryDate,
      cvv: cvv ?? this.cvv,
      cardType: cardType ?? this.cardType,
      status: status ?? this.status,
      brand: brand ?? this.brand,
      accountId: accountId ?? this.accountId,
      creditLimit: creditLimit ?? this.creditLimit,
      availableCredit: availableCredit ?? this.availableCredit,
      isContactless: isContactless ?? this.isContactless,
      isOnlineEnabled: isOnlineEnabled ?? this.isOnlineEnabled,
      isAtmEnabled: isAtmEnabled ?? this.isAtmEnabled,
      isPosEnabled: isPosEnabled ?? this.isPosEnabled,
      isInternationalEnabled: isInternationalEnabled ?? this.isInternationalEnabled,
      issuedDate: issuedDate ?? this.issuedDate,
      expiryDateTime: expiryDateTime ?? this.expiryDateTime,
      nickname: nickname ?? this.nickname,
    );
  }
}
