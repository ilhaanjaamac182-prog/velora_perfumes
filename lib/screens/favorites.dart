import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../data/app_state.dart';
import '../widgets/product_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          final list = appState.favorites;
          if (list.isEmpty) {
            return const Center(
              child: Text(
                'No favorites yet',
                style: TextStyle(color: AppColors.textMuted),
              ),
            );
          }
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 820),
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                itemCount: list.length,
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 240,
                  mainAxisExtent: 350,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                ),
                itemBuilder: (context, i) => ProductCard(product: list[i]),
              ),
            ),
          );
        },
      ),
    );
  }
}
