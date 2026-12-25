import 'package:flutter/material.dart';

import '../app_theme.dart';

class CategoryRow extends StatelessWidget {
  const CategoryRow({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 155,
      child: Row(
        children: const [
          Expanded(
            child: _CategoryCard(
              label: "Women's\nFragrances",
              imagePath: 'assets/images/royal_essence.png',
              icon: Icons.spa,
            ),
          ),
          SizedBox(width: 9),
          Expanded(
            child: _CategoryCard(
              label: "Men's\nFragrances",
              imagePath: 'assets/images/velora_rouge.png',
              icon: Icons.diamond,
            ),
          ),
          SizedBox(width: 9),
          Expanded(
            child: _CategoryCard(
              label: 'Gift Sets',
              imagePath: 'assets/images/oud_amber.png',
              icon: Icons.card_giftcard,
            ),
          ),
          SizedBox(width: 9),
          Expanded(
            child: _CategoryCard(
              label: 'Offers',
              imagePath: 'assets/images/velora_extrait.png',
              icon: Icons.local_offer,
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String label;
  final String? imagePath;
  final IconData icon;

  const _CategoryCard({
    required this.label,
    this.imagePath,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF161616),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.gold.withOpacity(0.55), width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.gold.withOpacity(0.08),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(7),
              child: imagePath != null
                  ? Image.asset(
                      imagePath!,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stack) {
                        return _iconView();
                      },
                    )
                  : _iconView(),
            ),
          ),

          Container(
            height: 43,
            width: double.infinity,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFF202020),
              border: Border(
                top: BorderSide(color: AppColors.gold.withOpacity(0.25)),
              ),
            ),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFFF5E6BD),
                fontSize: 10,
                fontWeight: FontWeight.w600,
                height: 1.2,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _iconView() {
    return Center(child: Icon(icon, color: AppColors.gold, size: 35));
  }
}
