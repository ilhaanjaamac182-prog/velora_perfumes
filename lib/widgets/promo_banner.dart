import 'package:flutter/material.dart';

import '../app_theme.dart';

class PromoBanner extends StatelessWidget {
  const PromoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        height: 200,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/velora_noir.png',
              fit: BoxFit.cover,
              alignment: Alignment.centerLeft,
              errorBuilder: (context, error, stack) =>
                  Container(color: AppColors.surface),
            ),

            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    AppColors.black.withValues(alpha: 0.95),
                    AppColors.black.withValues(alpha: 0.6),
                    AppColors.gold.withValues(alpha: 0.25),
                  ],
                  stops: const [0.0, 0.5, 1.0],
                ),
                border: Border.all(
                  color: AppColors.gold.withValues(alpha: 0.5),
                ),
                borderRadius: BorderRadius.circular(20),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Get 25% OFF',
                          style: TextStyle(
                            color: AppColors.textLight,
                            fontSize: 22,
                            fontFamily: 'serif',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'on your first order',
                          style: TextStyle(color: AppColors.textMuted),
                        ),
                        const SizedBox(height: 14),
                        ElevatedButton(
                          onPressed: () {},
                          child: const Text('Shop Now  →'),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 12),

                  const _PromoImage(path: 'assets/images/oud_amber.png'),

                  const SizedBox(width: 8),

                  const _PromoImage(path: 'assets/images/velora_extrait.png'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PromoImage extends StatelessWidget {
  final String path;

  const _PromoImage({required this.path});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 85,
      height: 150,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(
          path,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stack) => Container(
            color: AppColors.surface,
            child: const Icon(
              Icons.image_not_supported,
              color: AppColors.textMuted,
            ),
          ),
        ),
      ),
    );
  }
}
