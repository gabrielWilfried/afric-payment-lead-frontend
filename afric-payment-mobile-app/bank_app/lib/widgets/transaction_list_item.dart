import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../core/theme/app_theme.dart';
import '../models/transaction.dart';

class TransactionListItem extends StatelessWidget {
  final Transaction transaction;
  final VoidCallback? onTap;

  const TransactionListItem({
    super.key,
    required this.transaction,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
      leading: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: _getIconBackgroundColor().withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          _getTransactionIcon(),
          color: _getIconBackgroundColor(),
          size: 24,
        ),
      ),
      title: Text(
        transaction.description,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w600,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),
          Text(
            _getSubtitleText(),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppTheme.textSecondaryColor,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            DateFormat('MMM dd, yyyy - hh:mm a').format(transaction.transactionDate),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppTheme.textDisabledColor,
              fontSize: 11,
            ),
          ),
        ],
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            transaction.formattedAmount,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: transaction.isCredit 
                  ? AppTheme.successColor 
                  : AppTheme.errorColor,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: _getStatusColor().withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              transaction.statusDisplay,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: _getStatusColor(),
                fontWeight: FontWeight.w500,
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
      onTap: onTap,
    );
  }

  IconData _getTransactionIcon() {
    switch (transaction.category) {
      case TransactionCategory.food:
        return Icons.restaurant;
      case TransactionCategory.shopping:
        return Icons.shopping_bag;
      case TransactionCategory.transportation:
        return Icons.directions_car;
      case TransactionCategory.entertainment:
        return Icons.movie;
      case TransactionCategory.bills:
        return Icons.receipt_long;
      case TransactionCategory.healthcare:
        return Icons.medical_services;
      case TransactionCategory.education:
        return Icons.school;
      case TransactionCategory.travel:
        return Icons.flight;
      case TransactionCategory.transfer:
        return transaction.isCredit ? Icons.call_received : Icons.call_made;
      case TransactionCategory.investment:
        return Icons.trending_up;
      case TransactionCategory.other:
        return Icons.more_horiz;
    }
  }

  Color _getIconBackgroundColor() {
    switch (transaction.category) {
      case TransactionCategory.food:
        return Colors.orange;
      case TransactionCategory.shopping:
        return Colors.purple;
      case TransactionCategory.transportation:
        return Colors.blue;
      case TransactionCategory.entertainment:
        return Colors.pink;
      case TransactionCategory.bills:
        return Colors.red;
      case TransactionCategory.healthcare:
        return Colors.green;
      case TransactionCategory.education:
        return Colors.indigo;
      case TransactionCategory.travel:
        return Colors.teal;
      case TransactionCategory.transfer:
        return transaction.isCredit ? AppTheme.successColor : AppTheme.primaryColor;
      case TransactionCategory.investment:
        return Colors.amber;
      case TransactionCategory.other:
        return AppTheme.textSecondaryColor;
    }
  }

  Color _getStatusColor() {
    switch (transaction.status) {
      case TransactionStatus.completed:
        return AppTheme.successColor;
      case TransactionStatus.pending:
      case TransactionStatus.processing:
        return AppTheme.warningColor;
      case TransactionStatus.failed:
      case TransactionStatus.cancelled:
        return AppTheme.errorColor;
    }
  }

  String _getSubtitleText() {
    if (transaction.isCredit) {
      return 'From ${transaction.senderName ?? 'Unknown'}';
    } else {
      return 'To ${transaction.recipientName ?? 'Unknown'}';
    }
  }
}
