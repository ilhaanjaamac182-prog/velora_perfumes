import 'package:flutter/material.dart';

import '../app_theme.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _orders = true;
  bool _offers = true;
  bool _newArrivals = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _toggle(
            'Orders',
            'Get updates about your orders',
            _orders,
            (v) => setState(() => _orders = v),
          ),
          _toggle(
            'Offers',
            'Special prices and promotions',
            _offers,
            (v) => setState(() => _offers = v),
          ),
          _toggle(
            'New Arrivals',
            'When new perfumes are added',
            _newArrivals,
            (v) => setState(() => _newArrivals = v),
          ),
        ],
      ),
    );
  }

  Widget _toggle(
    String title,
    String subtitle,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.gold.withOpacity(0.4)),
      ),
      child: SwitchListTile(
        activeColor: AppColors.gold,
        title: Text(title, style: const TextStyle(color: AppColors.textLight)),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
        ),
        value: value,
        onChanged: onChanged,
      ),
    );
  }
}
