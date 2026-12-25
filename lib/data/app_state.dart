import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'products.dart';

class Order {
  final String id;
  final Map<Product, int> items;
  final double total;
  final DateTime date;

  const Order({
    required this.id,
    required this.items,
    required this.total,
    required this.date,
  });
}

class AppState extends ChangeNotifier {
  final Map<Product, int> _cart = {};
  final Set<Product> _favorites = {};
  final List<Order> _orders = [];
  final List<String> _addresses = [];

  bool _placingOrder = false;

  bool get placingOrder => _placingOrder;

  Map<Product, int> get cart => Map.unmodifiable(_cart);

  List<Product> get favorites => _favorites.toList();

  List<Order> get orders => List.unmodifiable(_orders);

  List<String> get addresses => List.unmodifiable(_addresses);

  int get cartCount => _cart.values.fold(0, (sum, quantity) => sum + quantity);

  double get total => _cart.entries.fold(
    0.0,
    (sum, entry) => sum + entry.key.price * entry.value,
  );

  bool isFavorite(Product product) {
    return _favorites.contains(product);
  }

  // FAVORITES
  void toggleFavorite(Product product) {
    if (_favorites.contains(product)) {
      _favorites.remove(product);
    } else {
      _favorites.add(product);
    }

    notifyListeners();
  }

  // ADD TO CART
  void addToCart(Product product) {
    _cart[product] = (_cart[product] ?? 0) + 1;
    notifyListeners();
  }

  // CHANGE QUANTITY
  void changeQty(Product product, int delta) {
    final quantity = (_cart[product] ?? 0) + delta;

    if (quantity <= 0) {
      _cart.remove(product);
    } else {
      _cart[product] = quantity;
    }

    notifyListeners();
  }

  // REMOVE FROM CART
  void removeFromCart(Product product) {
    _cart.remove(product);
    notifyListeners();
  }

  // PLACE ORDER - FIREBASE FIRESTORE
  Future<Order?> placeOrder() async {
    if (_cart.isEmpty || _placingOrder) {
      return null;
    }

    _placingOrder = true;
    notifyListeners();

    try {
      // CHECK LOGIN
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        throw Exception('Fadlan marka hore login samee.');
      }

      // COPY CART ITEMS
      final itemsSnapshot = Map<Product, int>.of(_cart);

      // CALCULATE TOTAL
      final orderTotal = itemsSnapshot.entries.fold(
        0.0,
        (sum, entry) => sum + entry.key.price * entry.value,
      );

      final date = DateTime.now();

      // CREATE FIRESTORE DOCUMENT
      final doc = FirebaseFirestore.instance.collection('orders').doc();

      // CREATE ORDER OBJECT
      final order = Order(
        id: doc.id,
        items: itemsSnapshot,
        total: orderTotal,
        date: date,
      );

      // SAVE ORDER TO FIRESTORE
      await doc.set({
        'orderId': doc.id,
        'userId': user.uid,
        'userEmail': user.email,
        'total': orderTotal,
        'date': FieldValue.serverTimestamp(),
        'status': 'pending',

        'items': itemsSnapshot.entries.map((entry) {
          return {
            'name': entry.key.name,
            'price': entry.key.price,
            'quantity': entry.value,
            'subtotal': entry.key.price * entry.value,
          };
        }).toList(),
      });

      // UPDATE LOCAL ORDERS
      _orders.insert(0, order);

      // CLEAR CART AFTER SUCCESS
      _cart.clear();

      return order;
    } catch (e) {
      debugPrint('FIREBASE ORDER ERROR: $e');
      rethrow;
    } finally {
      _placingOrder = false;
      notifyListeners();
    }
  }

  // CLEAR CART
  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  // ADD ADDRESS
  void addAddress(String address) {
    _addresses.add(address);
    notifyListeners();
  }

  // REMOVE ADDRESS
  void removeAddress(int index) {
    if (index >= 0 && index < _addresses.length) {
      _addresses.removeAt(index);
      notifyListeners();
    }
  }
}

// GLOBAL APP STATE
final AppState appState = AppState();
