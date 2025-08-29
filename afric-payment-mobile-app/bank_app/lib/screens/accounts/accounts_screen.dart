import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_constants.dart';
import '../../widgets/account_card.dart';
import '../../models/account.dart';
import 'package:decimal/decimal.dart';

class AccountsScreen extends StatefulWidget {
  const AccountsScreen({super.key});

  @override
  State<AccountsScreen> createState() => _AccountsScreenState();
}

class _AccountsScreenState extends State<AccountsScreen> {
  bool _isBalanceVisible = true;

  // Mock data - Replace with actual API calls
  final List<Account> _accounts = [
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
    Account(
      id: '2',
      accountNumber: '0987654321',
      accountName: 'Business Current',
      accountType: AccountType.business,
      status: AccountStatus.active,
      balance: Decimal.parse('75000.00'),
      availableBalance: Decimal.parse('70000.00'),
      currency: 'NGN',
      bankCode: 'ABC',
      sortCode: '123456',
      createdAt: DateTime.now().subtract(const Duration(days: 180)),
      updatedAt: DateTime.now(),
    ),
    Account(
      id: '3',
      accountNumber: '5678901234',
      accountName: 'Student Account',
      accountType: AccountType.student,
      status: AccountStatus.active,
      balance: Decimal.parse('25000.00'),
      availableBalance: Decimal.parse('25000.00'),
      currency: 'NGN',
      bankCode: 'ABC',
      sortCode: '123456',
      createdAt: DateTime.now().subtract(const Duration(days: 90)),
      updatedAt: DateTime.now(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Accounts'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              _isBalanceVisible ? Icons.visibility : Icons.visibility_off,
              color: Colors.white,
            ),
            onPressed: () => setState(() => _isBalanceVisible = !_isBalanceVisible),
          ),
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white),
            onPressed: () {
              // TODO: Navigate to add account
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Total Balance Summary
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppConstants.largePadding),
              decoration: const BoxDecoration(
                gradient: AppTheme.primaryGradient,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  Text(
                    'Total Balance',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _isBalanceVisible 
                        ? 'NGN ${_calculateTotalBalance().toStringAsFixed(2)}'
                        : 'NGN ••••••••',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildSummaryItem(
                        context,
                        'Active',
                        _accounts.where((a) => a.isActive).length.toString(),
                        Icons.check_circle_outline,
                      ),
                      _buildSummaryItem(
                        context,
                        'Accounts',
                        _accounts.length.toString(),
                        Icons.account_balance_wallet_outlined,
                      ),
                      _buildSummaryItem(
                        context,
                        'Currency',
                        'NGN',
                        Icons.attach_money,
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 200.ms).slideY(begin: -0.3, end: 0),
            
            const SizedBox(height: 24),
            
            // Accounts List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
                itemCount: _accounts.length,
                itemBuilder: (context, index) {
                  final account = _accounts[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: account.isPrimary 
                            ? AppTheme.primaryGradient 
                            : LinearGradient(
                                colors: [
                                  AppTheme.secondaryColor,
                                  AppTheme.secondaryDarkColor,
                                ],
                              ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: AccountCard(
                        account: account,
                        isBalanceVisible: _isBalanceVisible,
                        onTap: () {
                          // TODO: Navigate to account details
                        },
                      ),
                    ),
                  ).animate().fadeIn(
                    delay: Duration(milliseconds: 400 + (index * 100)),
                  ).slideX(begin: 0.3, end: 0);
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Navigate to add account
        },
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ).animate().scale(
        delay: 1000.ms,
        duration: 400.ms,
        curve: Curves.elasticOut,
      ),
    );
  }

  Widget _buildSummaryItem(BuildContext context, String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(
          icon,
          color: Colors.white,
          size: 20,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Colors.white.withOpacity(0.8),
          ),
        ),
      ],
    );
  }

  double _calculateTotalBalance() {
    return _accounts
        .map((account) => account.balance.toDouble())
        .reduce((a, b) => a + b);
  }
}
