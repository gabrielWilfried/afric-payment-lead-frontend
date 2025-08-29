import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_constants.dart';
import '../../services/auth_service.dart';
import '../../widgets/custom_button.dart';
import '../auth/login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notificationsEnabled = true;
  bool _biometricEnabled = false;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final biometric = await AuthService.isBiometricEnabled();
    setState(() {
      _biometricEnabled = biometric;
    });
  }

  Future<void> _logout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Logout'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await AuthService.logout();
      if (mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = AuthService.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.white),
            onPressed: () {
              // TODO: Navigate to edit profile
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Profile Header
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
                    // Profile Image
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: user?.profileImage != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(25),
                              child: Image.network(
                                user!.profileImage!,
                                fit: BoxFit.cover,
                              ),
                            )
                          : Icon(
                              Icons.person,
                              size: 50,
                              color: AppTheme.primaryColor,
                            ),
                    ).animate().scale(
                      duration: 600.ms,
                      curve: Curves.elasticOut,
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // User Name
                    Text(
                      user?.fullName ?? 'User Name',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ).animate().fadeIn(
                      delay: 200.ms,
                      duration: 600.ms,
                    ).slideY(begin: 0.3, end: 0),
                    
                    const SizedBox(height: 8),
                    
                    // User Email
                    Text(
                      user?.email ?? 'user@example.com',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ).animate().fadeIn(delay: 400.ms),
                    
                    const SizedBox(height: 16),
                    
                    // Verification Status
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildVerificationBadge(
                          'Email',
                          user?.isEmailVerified ?? false,
                        ),
                        const SizedBox(width: 16),
                        _buildVerificationBadge(
                          'Phone',
                          user?.isPhoneVerified ?? false,
                        ),
                      ],
                    ).animate().fadeIn(delay: 600.ms),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Profile Options
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Account Settings',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ).animate().fadeIn(delay: 800.ms),
                    
                    const SizedBox(height: 16),
                    
                    _buildProfileOption(
                      Icons.person_outline,
                      'Personal Information',
                      'Update your profile details',
                      () {
                        // TODO: Navigate to personal info
                      },
                    ).animate().fadeIn(delay: 900.ms),
                    
                    _buildProfileOption(
                      Icons.security,
                      'Security Settings',
                      'Manage PIN and security options',
                      () {
                        // TODO: Navigate to security settings
                      },
                    ).animate().fadeIn(delay: 1000.ms),
                    
                    _buildToggleOption(
                      Icons.fingerprint,
                      'Biometric Authentication',
                      'Use fingerprint or face ID',
                      _biometricEnabled,
                      (value) async {
                        setState(() => _biometricEnabled = value);
                        await AuthService.setBiometricEnabled(value);
                      },
                    ).animate().fadeIn(delay: 1100.ms),
                    
                    _buildToggleOption(
                      Icons.notifications_outlined,
                      'Push Notifications',
                      'Receive transaction alerts',
                      _notificationsEnabled,
                      (value) {
                        setState(() => _notificationsEnabled = value);
                        // TODO: Update notification settings
                      },
                    ).animate().fadeIn(delay: 1200.ms),
                    
                    const SizedBox(height: 24),
                    
                    Text(
                      'Support',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ).animate().fadeIn(delay: 1300.ms),
                    
                    const SizedBox(height: 16),
                    
                    _buildProfileOption(
                      Icons.help_outline,
                      'Help & Support',
                      'Get help and contact support',
                      () {
                        // TODO: Navigate to help
                      },
                    ).animate().fadeIn(delay: 1400.ms),
                    
                    _buildProfileOption(
                      Icons.privacy_tip_outlined,
                      'Privacy Policy',
                      'View our privacy policy',
                      () {
                        // TODO: Navigate to privacy policy
                      },
                    ).animate().fadeIn(delay: 1500.ms),
                    
                    _buildProfileOption(
                      Icons.description_outlined,
                      'Terms & Conditions',
                      'View terms and conditions',
                      () {
                        // TODO: Navigate to terms
                      },
                    ).animate().fadeIn(delay: 1600.ms),
                    
                    const SizedBox(height: 32),
                    
                    // Logout Button
                    CustomButton(
                      text: 'Logout',
                      onPressed: _logout,
                      variant: ButtonVariant.outlined,
                      textColor: AppTheme.errorColor,
                      backgroundColor: AppTheme.errorColor,
                      icon: const Icon(Icons.logout, color: AppTheme.errorColor),
                    ).animate().fadeIn(delay: 1700.ms),
                    
                    const SizedBox(height: 24),
                    
                    // App Version
                    Center(
                      child: Text(
                        'Version ${AppConstants.appVersion}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.textDisabledColor,
                        ),
                      ),
                    ).animate().fadeIn(delay: 1800.ms),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVerificationBadge(String label, bool isVerified) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isVerified 
            ? AppTheme.successColor.withOpacity(0.2)
            : AppTheme.warningColor.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isVerified ? AppTheme.successColor : AppTheme.warningColor,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isVerified ? Icons.verified : Icons.warning,
            color: isVerified ? AppTheme.successColor : AppTheme.warningColor,
            size: 16,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileOption(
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

  Widget _buildToggleOption(
    IconData icon,
    String title,
    String subtitle,
    bool value,
    Function(bool) onChanged,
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
        trailing: Switch(
          value: value,
          onChanged: onChanged,
          activeColor: AppTheme.primaryColor,
        ),
      ),
    );
  }
}
