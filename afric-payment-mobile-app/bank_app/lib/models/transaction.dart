import 'package:json_annotation/json_annotation.dart';
import 'package:decimal/decimal.dart';

part 'transaction.g.dart';

enum TransactionType {
  credit,
  debit,
  transfer,
  payment,
  deposit,
  withdrawal,
  fee,
  interest
}

enum TransactionStatus {
  pending,
  completed,
  failed,
  cancelled,
  processing
}

enum TransactionCategory {
  food,
  shopping,
  transportation,
  entertainment,
  bills,
  healthcare,
  education,
  travel,
  transfer,
  investment,
  other
}

@JsonSerializable()
class Transaction {
  final String id;
  final String accountId;
  final TransactionType type;
  final TransactionStatus status;
  final TransactionCategory category;
  final Decimal amount;
  final String currency;
  final String description;
  final String? reference;
  final String? recipientName;
  final String? recipientAccount;
  final String? senderName;
  final String? senderAccount;
  final DateTime transactionDate;
  final DateTime createdAt;
  final Map<String, dynamic>? metadata;

  Transaction({
    required this.id,
    required this.accountId,
    required this.type,
    required this.status,
    required this.category,
    required this.amount,
    required this.currency,
    required this.description,
    this.reference,
    this.recipientName,
    this.recipientAccount,
    this.senderName,
    this.senderAccount,
    required this.transactionDate,
    required this.createdAt,
    this.metadata,
  });

  String get formattedAmount {
    final prefix = type == TransactionType.credit ? '+' : '-';
    return '$prefix$currency ${amount.toStringAsFixed(2)}';
  }

  String get typeDisplay {
    switch (type) {
      case TransactionType.credit:
        return 'Credit';
      case TransactionType.debit:
        return 'Debit';
      case TransactionType.transfer:
        return 'Transfer';
      case TransactionType.payment:
        return 'Payment';
      case TransactionType.deposit:
        return 'Deposit';
      case TransactionType.withdrawal:
        return 'Withdrawal';
      case TransactionType.fee:
        return 'Fee';
      case TransactionType.interest:
        return 'Interest';
    }
  }

  String get statusDisplay {
    switch (status) {
      case TransactionStatus.pending:
        return 'Pending';
      case TransactionStatus.completed:
        return 'Completed';
      case TransactionStatus.failed:
        return 'Failed';
      case TransactionStatus.cancelled:
        return 'Cancelled';
      case TransactionStatus.processing:
        return 'Processing';
    }
  }

  String get categoryDisplay {
    switch (category) {
      case TransactionCategory.food:
        return 'Food & Dining';
      case TransactionCategory.shopping:
        return 'Shopping';
      case TransactionCategory.transportation:
        return 'Transportation';
      case TransactionCategory.entertainment:
        return 'Entertainment';
      case TransactionCategory.bills:
        return 'Bills & Utilities';
      case TransactionCategory.healthcare:
        return 'Healthcare';
      case TransactionCategory.education:
        return 'Education';
      case TransactionCategory.travel:
        return 'Travel';
      case TransactionCategory.transfer:
        return 'Transfer';
      case TransactionCategory.investment:
        return 'Investment';
      case TransactionCategory.other:
        return 'Other';
    }
  }

  bool get isCredit => type == TransactionType.credit || type == TransactionType.deposit;
  bool get isCompleted => status == TransactionStatus.completed;
  bool get isPending => status == TransactionStatus.pending || status == TransactionStatus.processing;
  bool get isFailed => status == TransactionStatus.failed || status == TransactionStatus.cancelled;

  factory Transaction.fromJson(Map<String, dynamic> json) => _$TransactionFromJson(json);
  Map<String, dynamic> toJson() => _$TransactionToJson(this);

  Transaction copyWith({
    String? id,
    String? accountId,
    TransactionType? type,
    TransactionStatus? status,
    TransactionCategory? category,
    Decimal? amount,
    String? currency,
    String? description,
    String? reference,
    String? recipientName,
    String? recipientAccount,
    String? senderName,
    String? senderAccount,
    DateTime? transactionDate,
    DateTime? createdAt,
    Map<String, dynamic>? metadata,
  }) {
    return Transaction(
      id: id ?? this.id,
      accountId: accountId ?? this.accountId,
      type: type ?? this.type,
      status: status ?? this.status,
      category: category ?? this.category,
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
      description: description ?? this.description,
      reference: reference ?? this.reference,
      recipientName: recipientName ?? this.recipientName,
      recipientAccount: recipientAccount ?? this.recipientAccount,
      senderName: senderName ?? this.senderName,
      senderAccount: senderAccount ?? this.senderAccount,
      transactionDate: transactionDate ?? this.transactionDate,
      createdAt: createdAt ?? this.createdAt,
      metadata: metadata ?? this.metadata,
    );
  }
}
