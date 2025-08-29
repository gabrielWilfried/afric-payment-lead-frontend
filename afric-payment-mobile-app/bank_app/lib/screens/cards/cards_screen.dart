import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_constants.dart';
import '../../widgets/bank_card_widget.dart';
import '../../models/card.dart';
import 'package:decimal/decimal.dart';

class CardsScreen extends StatefulWidget {
  const CardsScreen({super.key});

  @override
  State<CardsScreen> createState() => _CardsScreenState();
}

class _CardsScreenState extends State<CardsScreen> {
  // Mock data - Replace with actual API calls
  final List<BankCard> _cards = [
    BankCard(
      id: '1',
      cardNumber: '4532123456789012',
      cardHolderName: 'DEMO USER',
      expiryDate: '12/26',
      cvv: '123',
      cardType: CardType.debit,
      status: CardStatus.active,
      brand: CardBrand.visa,
      accountId: '1',
      issuedDate: DateTime.now().subtract(const Duration(days: 365)),
      expiryDateTime: DateTime.now().add(const Duration(days: 730)),
      nickname: 'Primary Card',
    ),
    BankCard(
      id: '2',
      cardNumber: '5555666677778888',
      cardHolderName: 'DEMO USER',
      expiryDate: '09/27',
      cvv: '456',
      cardType: CardType.credit,
      status: CardStatus.active,
      brand: CardBrand.mastercard,
      accountId: '2',
      creditLimit: Decimal.parse('500000.00'),
      availableCredit: Decimal.parse('450000.00'),
      issuedDate: DateTime.now().subtract(const Duration(days: 180)),
      expiryDateTime: DateTime.now().add(const Duration(days: 1095)),
      nickname: 'Business Credit',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cards'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_card, color: Colors.white),
            onPressed: () {
              // TODO: Navigate to add card
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cards Summary Header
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
                      'Total Cards',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _cards.length.toString(),
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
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
                          _cards.where((c) => c.isActive).length.toString(),
                          Icons.check_circle_outline,
                        ),
                        _buildSummaryItem(
                          context,
                          'Debit',
                          _cards.where((c) => c.cardType == CardType.debit).length.toString(),
                          Icons.payment,
                        ),
                        _buildSummaryItem(
                          context,
                          'Credit',
                          _cards.where((c) => c.cardType == CardType.credit).length.toString(),
                          Icons.credit_card,
                        ),
                      ],
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 200.ms).slideY(begin: -0.3, end: 0),
              
              const SizedBox(height: 24),
              
              // Cards List
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your Cards',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ).animate().fadeIn(delay: 400.ms),
                    
                    const SizedBox(height: 16),
                    
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _cards.length,
                      itemBuilder: (context, index) {
                        final card = _cards[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: BankCardWidget(
                            card: card,
                            onTap: () {
                              // TODO: Navigate to card details
                            },
                          ),
                        ).animate().fadeIn(
                          delay: Duration(milliseconds: 600 + (index * 200)),
                        ).slideX(begin: 0.3, end: 0);
                      },
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Card Actions
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Card Services',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ).animate().fadeIn(delay: 1000.ms),
                    
                    const SizedBox(height: 16),
                    
                    _buildCardAction(
                      context,
                      Icons.add_card,
                      'Order New Card',
                      'Request a new debit or credit card',
                      () {
                        // TODO: Navigate to order card
                      },
                    ).animate().fadeIn(delay: 1100.ms),
                    
                    _buildCardAction(
                      context,
                      Icons.block,
                      'Block/Unblock Card',
                      'Manage your card security',
                      () {
                        // TODO: Navigate to block/unblock card
                      },
                    ).animate().fadeIn(delay: 1200.ms),
                    
                    _buildCardAction(
                      context,
                      Icons.pin,
                      'Change PIN',
                      'Update your card PIN',
                      () {
                        // TODO: Navigate to change PIN
                      },
                    ).animate().fadeIn(delay: 1300.ms),
                    
                    _buildCardAction(
                      context,
                      Icons.settings,
                      'Card Settings',
                      'Manage limits and preferences',
                      () {
                        // TODO: Navigate to card settings
                      },
                    ).animate().fadeIn(delay: 1400.ms),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Navigate to add card
        },
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ).animate().scale(
        delay: 1500.ms,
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

  Widget _buildCardAction(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppTheme.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: AppTheme.primaryColor,
            size: 24,
          ),
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppTheme.textSecondaryColor,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: AppTheme.textSecondaryColor,
        ),
        onTap: onTap,
      ),
    );
  }
}
