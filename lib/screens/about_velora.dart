import 'package:flutter/material.dart';

import '../app_theme.dart';

class AboutVeloraScreen extends StatelessWidget {
  const AboutVeloraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About Velora')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 24),
            const Text(
              'V',
              style: TextStyle(
                color: AppColors.gold,
                fontSize: 72,
                fontFamily: 'serif',
              ),
            ),
            const Text(
              'VALORA',
              style: TextStyle(
                color: AppColors.gold,
                fontSize: 26,
                letterSpacing: 6,
                fontFamily: 'serif',
              ),
            ),
            const Text(
              'PERFUME',
              style: TextStyle(
                color: AppColors.textMuted,
                fontSize: 12,
                letterSpacing: 4,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Smell Luxury. Feel Elegance.',
              style: TextStyle(color: AppColors.textLight, fontSize: 16),
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.gold.withOpacity(0.4)),
              ),
              child: const Text(
                'Velora is a luxury perfume shopping app. Our goal is to help you easily find premium perfumes, check their details, and place your order.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textMuted, height: 1.6),
              ),
            ),
            const Spacer(),
            const Text(
              'Version 1.0.0',
              style: TextStyle(color: AppColors.textMuted, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
