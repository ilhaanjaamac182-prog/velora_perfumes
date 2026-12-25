import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../data/app_state.dart';
import '../data/auth_state.dart';
import 'about_velora.dart';
import 'addresses.dart';
import 'help_support.dart';
import 'notifications.dart';
import 'orders.dart';
import 'payment_methods.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: const [
          Icon(Icons.settings_outlined, color: AppColors.gold),
          SizedBox(width: 16),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          children: [
            const Center(
              child: CircleAvatar(
                radius: 40,
                backgroundColor: AppColors.surface,
                child: Icon(Icons.person, size: 40, color: AppColors.gold),
              ),
            ),
            const SizedBox(height: 12),
            const Center(
              child: Text(
                'ilhaanjaama182@gmail.com',
                style: TextStyle(
                  color: AppColors.textLight,
                  fontSize: 20,
                  fontFamily: 'serif',
                ),
              ),
            ),
            Center(
              child: Text(
                authState.email ?? '',
                style: const TextStyle(color: AppColors.textMuted),
              ),
            ),
            const SizedBox(height: 24),
            _tile(
              context,
              Icons.receipt_long_outlined,
              'My Orders',
              () => const OrdersScreen(),
            ),
            _tile(
              context,
              Icons.location_on_outlined,
              'Addresses',
              () => const AddressesScreen(),
            ),
            _tile(
              context,
              Icons.credit_card_outlined,
              'Payment Methods',
              () => const PaymentMethodsScreen(),
            ),
            _tile(
              context,
              Icons.notifications_none,
              'Notifications',
              () => const NotificationsScreen(),
            ),
            _tile(
              context,
              Icons.help_outline,
              'Help & Support',
              () => const HelpSupportScreen(),
            ),
            _tile(
              context,
              Icons.info_outline,
              'About Velora',
              () => const AboutVeloraScreen(),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                appState.clearCart();
                authState.logout();
              },
              child: const Text('Log Out'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tile(
    BuildContext context,
    IconData icon,
    String title,
    Widget Function() pageBuilder,
  ) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      minLeadingWidth: 28,
      leading: Icon(icon, color: AppColors.gold),
      title: Text(
        title,
        style: const TextStyle(color: AppColors.textLight, fontSize: 16),
      ),
      trailing: const Icon(Icons.chevron_right, color: AppColors.textMuted),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => pageBuilder()),
      ),
    );
  }
}
