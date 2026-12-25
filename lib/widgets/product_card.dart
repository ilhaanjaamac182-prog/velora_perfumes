import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../data/app_state.dart';
import '../data/cart_service.dart';
import '../data/products.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.gold.withOpacity(0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _Badge(text: product.badge),
              ListenableBuilder(
                listenable: appState,
                builder: (context, _) {
                  final fav = appState.isFavorite(product);
                  return GestureDetector(
                    onTap: () => appState.toggleFavorite(product),
                    child: Icon(
                      fav ? Icons.favorite : Icons.favorite_border,
                      color: AppColors.gold,
                      size: 18,
                    ),
                  );
                },
              ),
            ],
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Image.asset(
                product.imagePath,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stack) => const Center(
                  child: Icon(
                    Icons.image_not_supported,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
            ),
          ),
          Text(
            product.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.textLight,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '★ ${product.rating} (${(product.reviews / 1000).toStringAsFixed(0)}k)',
            style: const TextStyle(color: AppColors.gold, fontSize: 12),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Text(
                '\$${product.price.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: AppColors.textLight,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                '\$${product.oldPrice.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 11,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () async {
                  await CartService.addItem(
                    name: product.name,
                    price: product.price.toDouble(),
                  );
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Added to cart'),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
                child: const CircleAvatar(
                  radius: 16,
                  backgroundColor: AppColors.champagne,
                  child: Icon(
                    Icons.shopping_cart_outlined,
                    size: 16,
                    color: AppColors.black,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;

  const _Badge({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.gold,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.black,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
