import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_constants.dart';
import '../../services/auth_service.dart';
import '../../widgets/account_card.dart';
import '../../widgets/quick_action_button.dart';
import '../../widgets/transaction_list_item.dart';
import '../accounts/accounts_screen.dart';
import '../transfers/transfer_screen.dart';
import '../cards/cards_screen.dart';
import '../profile/profile_screen.dart';
import '../../models/account.dart';
import '../../models/transaction.dart';
import 'package:decimal/decimal.dart';

class MainDashboard extends StatefulWidget {
  const MainDashboard({super.key});

  @override
  State<MainDashboard> createState() => _MainDashboardState();
}

class _MainDashboardState extends State<MainDashboard> {
  int _currentIndex = 0;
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
  ];

  final List<Transaction> _recentTransactions = [
    Transaction(
      id: '1',
      accountId: '1',
      type: TransactionType.credit,
      status: TransactionStatus.completed,
      category: TransactionCategory.transfer,
      amount: Decimal.parse('25000.00'),
      currency: 'NGN',
      description: 'Salary Payment',
      senderName: 'Tech Corp Ltd',
      transactionDate: DateTime.now().subtract(const Duration(hours: 2)),
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    Transaction(
      id: '2',
      accountId: '1',
      type: TransactionType.debit,
      status: TransactionStatus.completed,
      category: TransactionCategory.food,
      amount: Decimal.parse('3500.00'),
      currency: 'NGN',
      description: 'Grocery Shopping',
      recipientName: 'ShopRite',
      transactionDate: DateTime.now().subtract(const Duration(days: 1)),
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Transaction(
      id: '3',
      accountId: '1',
      type: TransactionType.debit,
      status: TransactionStatus.pending,
      category: TransactionCategory.bills,
      amount: Decimal.parse('15000.00'),
      currency: 'NGN',
      description: 'Electricity Bill',
      recipientName: 'NEPA',
      transactionDate: DateTime.now().subtract(const Duration(hours: 6)),
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          _buildHomeTab(),
          const AccountsScreen(),
          const TransferScreen(),
          const CardsScreen(),
          const ProfileScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppTheme.primaryColor,
        unselectedItemColor: AppTheme.textSecondaryColor,
        backgroundColor: Colors.white,
        elevation: 8,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet_outlined),
            activeIcon: Icon(Icons.account_balance_wallet),
            label: 'Accounts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.send_outlined),
            activeIcon: Icon(Icons.send),
            label: 'Transfer',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.credit_card_outlined),
            activeIcon: Icon(Icons.credit_card),
            label: 'Cards',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outlined),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildHomeTab() {
    final user = AuthService.currentUser;
    final primaryAccount = _accounts.firstWhere((account) => account.isPrimary);
    
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(AppConstants.largePadding),
              decoration: const BoxDecoration(
                gradient: AppTheme.primaryGradient,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // User Greeting
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _getGreeting(),
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.white.withOpacity(0.9),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            user?.firstName ?? 'User',
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.notifications_outlined, color: Colors.white),
                            onPressed: () {
                              // TODO: Navigate to notifications
                            },
                          ),
                          CircleAvatar(
                            backgroundColor: Colors.white,
                            child: Icon(
                              Icons.person,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ).animate().fadeIn(delay: 200.ms),
                  
                  const SizedBox(height: 24),
                  
                  // Balance Card
                  AccountCard(
                    account: primaryAccount,
                    isBalanceVisible: _isBalanceVisible,
                    onToggleVisibility: () => setState(() => _isBalanceVisible = !_isBalanceVisible),
                  ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.3, end: 0),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Quick Actions
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quick Actions',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: QuickActionButton(
                          icon: Icons.send,
                          label: 'Transfer',
                          onTap: () => setState(() => _currentIndex = 2),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: QuickActionButton(
                          icon: Icons.qr_code_scanner,
                          label: 'QR Pay',
                          onTap: () {
                            // TODO: Navigate to QR scanner
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: QuickActionButton(
                          icon: Icons.receipt_long,
                          label: 'Bills',
                          onTap: () {
                            // TODO: Navigate to bill payment
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: QuickActionButton(
                          icon: Icons.more_horiz,
                          label: 'More',
                          onTap: () {
                            // TODO: Show more options
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.3, end: 0),
            
            const SizedBox(height: 32),
            
            // Recent Transactions
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Recent Transactions',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () => setState(() => _currentIndex = 1),
                        child: const Text('View All'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  // Transaction List
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _recentTransactions.length,
                    separatorBuilder: (context, index) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final transaction = _recentTransactions[index];
                      return TransactionListItem(
                        transaction: transaction,
                        onTap: () {
                          // TODO: Navigate to transaction details
                        },
                      ).animate().fadeIn(
                        delay: Duration(milliseconds: 800 + (index * 100)),
                      ).slideX(begin: 0.3, end: 0);
                    },
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }
}
