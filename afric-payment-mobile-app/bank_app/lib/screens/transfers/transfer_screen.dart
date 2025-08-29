import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_constants.dart';
import '../../widgets/quick_action_button.dart';

class TransferScreen extends StatefulWidget {
  const TransferScreen({super.key});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transfer Money'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.history, color: Colors.white),
            onPressed: () {
              // TODO: Navigate to transfer history
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Quick Transfer Options
              Text(
                'Quick Transfer',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fadeIn(delay: 200.ms),
              
              const SizedBox(height: 16),
              
              Row(
                children: [
                  Expanded(
                    child: QuickActionButton(
                      icon: Icons.account_balance,
                      label: 'Bank Transfer',
                      onTap: () {
                        // TODO: Navigate to bank transfer
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: QuickActionButton(
                      icon: Icons.qr_code_scanner,
                      label: 'QR Transfer',
                      onTap: () {
                        // TODO: Navigate to QR transfer
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: QuickActionButton(
                      icon: Icons.phone_android,
                      label: 'Phone Number',
                      onTap: () {
                        // TODO: Navigate to phone transfer
                      },
                    ),
                  ),
                ],
              ).animate().fadeIn(delay: 400.ms).slideX(begin: -0.3, end: 0),
              
              const SizedBox(height: 32),
              
              // Recent Beneficiaries
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recent Beneficiaries',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      // TODO: Navigate to all beneficiaries
                    },
                    child: const Text('View All'),
                  ),
                ],
              ).animate().fadeIn(delay: 600.ms),
              
              const SizedBox(height: 16),
              
              // Beneficiaries List
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _mockBeneficiaries.length,
                separatorBuilder: (context, index) => const Divider(),
                itemBuilder: (context, index) {
                  final beneficiary = _mockBeneficiaries[index];
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
                      child: Text(
                        beneficiary['name']!.substring(0, 1).toUpperCase(),
                        style: const TextStyle(
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(
                      beneficiary['name']!,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(
                      beneficiary['bank']!,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondaryColor,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: AppTheme.textSecondaryColor,
                    ),
                    onTap: () {
                      // TODO: Navigate to transfer to this beneficiary
                    },
                  ).animate().fadeIn(
                    delay: Duration(milliseconds: 800 + (index * 100)),
                  ).slideX(begin: 0.3, end: 0);
                },
              ),
              
              const SizedBox(height: 32),
              
              // Other Transfer Options
              Text(
                'Other Options',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fadeIn(delay: 1200.ms),
              
              const SizedBox(height: 16),
              
              _buildTransferOption(
                context,
                Icons.schedule_send,
                'Scheduled Transfer',
                'Set up recurring transfers',
                () {
                  // TODO: Navigate to scheduled transfers
                },
              ).animate().fadeIn(delay: 1300.ms),
              
              _buildTransferOption(
                context,
                Icons.request_quote,
                'Request Money',
                'Request payment from others',
                () {
                  // TODO: Navigate to request money
                },
              ).animate().fadeIn(delay: 1400.ms),
              
              _buildTransferOption(
                context,
                Icons.people_alt,
                'Split Bill',
                'Share expenses with friends',
                () {
                  // TODO: Navigate to split bill
                },
              ).animate().fadeIn(delay: 1500.ms),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTransferOption(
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

  // Mock data
  final List<Map<String, String>> _mockBeneficiaries = [
    {'name': 'John Doe', 'bank': 'First Bank Nigeria'},
    {'name': 'Jane Smith', 'bank': 'Access Bank'},
    {'name': 'Mike Johnson', 'bank': 'GTBank'},
  ];
}
