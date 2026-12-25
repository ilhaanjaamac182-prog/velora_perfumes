class Product {
  final int id;
  final String name;
  final String subtitle;
  final double price;
  final double oldPrice;
  final double rating;
  final int reviews;
  final String badge;
  final String imagePath;
  final String category;

  const Product({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.price,
    required this.oldPrice,
    required this.rating,
    required this.reviews,
    required this.badge,
    required this.imagePath,
    required this.category,
  });
}

final List<Product> products = const [
  Product(
    id: 1,
    name: 'Valora Noir',
    subtitle: 'Eau de Parfum · 50ml',
    price: 89.99,
    oldPrice: 119.99,
    rating: 4.8,
    reviews: 12000,
    badge: 'Top Rated',
    imagePath: 'assets/images/velora_noir.png',
    category: 'men',
  ),
  Product(
    id: 2,
    name: 'Royal Essence',
    subtitle: 'Eau de Parfum · 50ml',
    price: 79.99,
    oldPrice: 99.99,
    rating: 4.8,
    reviews: 8000,
    badge: 'Popular',
    imagePath: 'assets/images/royal_essence.png',
    category: 'women',
  ),
  Product(
    id: 3,
    name: 'Oud & Amber',
    subtitle: 'Roll-On · 10ml',
    price: 39.99,
    oldPrice: 49.99,
    rating: 4.7,
    reviews: 3200,
    badge: 'New',
    imagePath: 'assets/images/oud_amber.png',
    category: 'unisex',
  ),
  Product(
    id: 4,
    name: 'Velora Vanille',
    subtitle: 'Eau de Parfum · 100ml',
    price: 35.99,
    oldPrice: 84.99,
    rating: 4.6,
    reviews: 2100,
    badge: 'Sweet',
    imagePath: 'assets/images/velora_vanille.png',
    category: 'women',
  ),
  Product(
    id: 5,
    name: 'Velora Rouge',
    subtitle: 'Parfum · 50ml',
    price: 50.99,
    oldPrice: 109.99,
    rating: 4.9,
    reviews: 5400,
    badge: 'Best Seller',
    imagePath: 'assets/images/velora_rouge.png',
    category: 'men',
  ),
];
