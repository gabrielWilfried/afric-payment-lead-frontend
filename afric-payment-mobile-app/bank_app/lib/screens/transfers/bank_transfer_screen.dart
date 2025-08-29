import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/validators.dart';
import '../../core/utils/formatters.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../models/account.dart';
import 'package:decimal/decimal.dart';

class BankTransferScreen extends StatefulWidget {
  const BankTransferScreen({super.key});

  @override
  State<BankTransferScreen> createState() => _BankTransferScreenState();
}

class _BankTransferScreenState extends State<BankTransferScreen> {
  final _formKey = GlobalKey<FormState>();
  final _accountNumberController = TextEditingController();
  final _bankCodeController = TextEditingController();
  final _amountController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _recipientNameController = TextEditingController();
  
  bool _isLoading = false;
  Account? _selectedAccount;
  
  // Mock user accounts
  final List<Account> _userAccounts = [
    Account(
      id: '1',
      accountNumber: '1234567890',
      accountName: 'Primary Savings',
      accountType: AccountType.savings,
      status: AccountStatus.active,
      balance: Decimal.parse('150000.00'),
      availableBalance: Decimal.parse('150000.00'),
      currency: 'NGN',
      bankCode: 'ABC',
      sortCode: '123456',
      createdAt: DateTime.now().subtract(const Duration(days: 365)),
      updatedAt: DateTime.now(),
      isPrimary: true,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _selectedAccount = _userAccounts.first;
  }

  Future<void> _processTransfer() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedAccount == null) return;

    final amount = double.parse(_amountController.text);
    
    // Check if amount exceeds available balance
    if (amount > _selectedAccount!.availableBalance.toDouble()) {
      _showErrorSnackBar(AppConstants.insufficientFundsMessage);
      return;
    }
    
    // Check daily limit
    if (amount > AppConstants.singleTransferLimit) {
      _showErrorSnackBar(AppConstants.dailyLimitExceededMessage);
      return;
    }

    setState(() => _isLoading = true);

    // TODO: Replace with actual API call
    await Future.delayed(const Duration(seconds: 3));

    setState(() => _isLoading = false);

    // Show success dialog
    _showSuccessDialog();
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppTheme.successColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.check_circle,
                color: AppTheme.successColor,
                size: 40,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Transfer Successful!',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.successColor,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              'Your transfer of ${Formatters.formatCurrency(double.parse(_amountController.text))} has been processed successfully.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      Navigator.of(context).pop();
                    },
                    child: const Text('Done'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      // TODO: Navigate to receipt
                    },
                    child: const Text('View Receipt'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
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

  @override
  void dispose() {
    _accountNumberController.dispose();
    _bankCodeController.dispose();
    _amountController.dispose();
    _descriptionController.dispose();
    _recipientNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bank Transfer'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppConstants.defaultPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // From Account Selection
                      Text(
                        'Transfer From',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ).animate().fadeIn(delay: 200.ms),
                      
                      const SizedBox(height: 16),
                      
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppTheme.primaryColor.withOpacity(0.3)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _selectedAccount!.accountName,
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '**** ${_selectedAccount!.accountNumber.substring(6)}',
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppTheme.textSecondaryColor,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Available: ${_selectedAccount!.formattedAvailableBalance}',
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppTheme.successColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.account_balance,
                              color: AppTheme.primaryColor,
                            ),
                          ],
                        ),
                      ).animate().fadeIn(delay: 400.ms),
                      
                      const SizedBox(height: 24),
                      
                      // Recipient Information
                      Text(
                        'Transfer To',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ).animate().fadeIn(delay: 600.ms),
                      
                      const SizedBox(height: 16),
                      
                      CustomTextField(
                        controller: _recipientNameController,
                        label: 'Recipient Name',
                        hintText: 'Enter recipient full name',
                        textCapitalization: TextCapitalization.words,
                        prefixIcon: Icons.person_outline,
                        validator: (value) => Validators.validateName(value, 'Recipient name'),
                      ).animate().fadeIn(delay: 700.ms),
                      
                      const SizedBox(height: 16),
                      
                      CustomTextField(
                        controller: _accountNumberController,
                        label: 'Account Number',
                        hintText: '1234567890',
                        keyboardType: TextInputType.number,
                        prefixIcon: Icons.account_balance_outlined,
                        validator: Validators.validateAccountNumber,
                      ).animate().fadeIn(delay: 800.ms),
                      
                      const SizedBox(height: 16),
                      
                      CustomTextField(
                        controller: _bankCodeController,
                        label: 'Bank Code',
                        hintText: 'Enter bank code',
                        textCapitalization: TextCapitalization.characters,
                        prefixIcon: Icons.business,
                        validator: Validators.validateBankCode,
                      ).animate().fadeIn(delay: 900.ms),
                      
                      const SizedBox(height: 24),
                      
                      // Transfer Details
                      Text(
                        'Transfer Details',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ).animate().fadeIn(delay: 1000.ms),
                      
                      const SizedBox(height: 16),
                      
                      CustomTextField(
                        controller: _amountController,
                        label: 'Amount',
                        hintText: '0.00',
                        keyboardType: TextInputType.numberWithOptions(decimal: true),
                        prefixIcon: Icons.money,
                        validator: (value) => Validators.validateAmount(
                          value,
                          minAmount: 100,
                          maxAmount: AppConstants.singleTransferLimit,
                        ),
                        onChanged: (value) {
                          // Format currency input
                          final formatted = Formatters.formatInputCurrency(value);
                          if (formatted != value) {
                            _amountController.value = TextEditingValue(
                              text: formatted,
                              selection: TextSelection.collapsed(offset: formatted.length),
                            );
                          }
                        },
                      ).animate().fadeIn(delay: 1100.ms),
                      
                      const SizedBox(height: 16),
                      
                      CustomTextField(
                        controller: _descriptionController,
                        label: 'Description (Optional)',
                        hintText: 'What is this transfer for?',
                        textCapitalization: TextCapitalization.sentences,
                        prefixIcon: Icons.note_outlined,
                        maxLength: 100,
                        validator: (value) {
                          if (value != null && value.isNotEmpty) {
                            return Validators.validateTransactionDescription(value);
                          }
                          return null;
                        },
                      ).animate().fadeIn(delay: 1200.ms),
                    ],
                  ),
                ),
              ),
              
              // Transfer Button
              Container(
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                child: CustomButton(
                  text: 'Transfer Money',
                  onPressed: _processTransfer,
                  isLoading: _isLoading,
                  icon: const Icon(Icons.send, color: Colors.white),
                ).animate().fadeIn(delay: 1400.ms).slideY(begin: 0.3, end: 0),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
