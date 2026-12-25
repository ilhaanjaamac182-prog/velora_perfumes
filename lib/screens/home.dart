import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../data/products.dart';
import '../widgets/home_header.dart';
import '../widgets/category_row.dart';
import '../widgets/product_card.dart';
import '../widgets/promo_banner.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeHeader(),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: CategoryRow(),
              ),
              const SizedBox(height: 24),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Best Sellers',
                      style: TextStyle(
                        color: AppColors.textLight,
                        fontFamily: 'serif',
                        fontSize: 20,
                      ),
                    ),
                    Text('See All →', style: TextStyle(color: AppColors.gold)),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 300,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: products.length,
                  itemBuilder: (context, i) => Padding(
                    padding: const EdgeInsets.only(right: 14),
                    child: SizedBox(
                      width: 170,
                      child: ProductCard(product: products[i]),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: PromoBanner(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
