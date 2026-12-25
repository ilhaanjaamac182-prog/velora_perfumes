import 'package:flutter/material.dart';

import '../app_theme.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'V',
                style: TextStyle(
                  color: AppColors.gold,
                  fontSize: 40,
                  fontFamily: 'serif',
                ),
              ),
              const SizedBox(width: 10),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'VALORA',
                    style: TextStyle(
                      color: AppColors.gold,
                      fontSize: 20,
                      letterSpacing: 4,
                      fontFamily: 'serif',
                    ),
                  ),
                  Text(
                    'PERFUME',
                    style: TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 10,
                      letterSpacing: 3,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Stack(
                children: [
                  const Icon(Icons.notifications_none, color: AppColors.gold),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.rose,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'WELCOME TO\nVELORA_PERFUMES',
            style: TextStyle(
              color: AppColors.textLight,
              fontSize: 24,
              fontFamily: 'serif',
              fontWeight: FontWeight.w600,
              height: 1.25,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: () {}, child: const Text('Shop Now  →')),
          const SizedBox(height: 20),
          TextField(
            style: const TextStyle(color: AppColors.textLight),
            decoration: InputDecoration(
              hintText: 'Search for perfumes...',
              hintStyle: const TextStyle(color: AppColors.textMuted),
              prefixIcon: const Icon(Icons.search, color: AppColors.gold),
              suffixIcon: const Icon(Icons.tune, color: AppColors.gold),
              filled: true,
              fillColor: AppColors.surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: const BorderSide(color: AppColors.gold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
