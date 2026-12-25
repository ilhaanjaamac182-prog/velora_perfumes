import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../data/cart_service.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  bool _placing = false;

  void _snack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _checkout() async {
    if (_placing) return;

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      _snack('Please log in first.');
      return;
    }

    setState(() => _placing = true);

    try {
      final db = FirebaseFirestore.instance;
      final userRef = db.collection('users').doc(user.uid);

      // 1. Cart items
      final cartSnap = await userRef.collection('cart').get();
      if (cartSnap.docs.isEmpty) {
        _snack('Your cart is empty.');
        return;
      }

      // 2. Payment method
      final pay = await userRef.collection('settings').doc('payment').get();
      final method = pay.data()?['method'] as String? ?? 'Cash';

      // 3. Latest address
      final addrSnap = await userRef
          .collection('addresses')
          .orderBy('createdAt', descending: true)
          .limit(1)
          .get();
      if (addrSnap.docs.isEmpty) {
        _snack('Please add an address first.');
        return;
      }
      final addr = addrSnap.docs.first.data();

      // 4. Total
      double total = 0;
      final items = <Map<String, dynamic>>[];
      for (final d in cartSnap.docs) {
        final price = (d['price'] as num).toDouble();
        final qty = (d['qty'] as num).toInt();
        total += price * qty;
        items.add({'name': d['name'], 'price': price, 'qty': qty});
      }

      // 5. Save order
      final orderRef = await db.collection('orders').add({
        'userId': user.uid,
        'userEmail': user.email ?? '',
        'items': items,
        'total': total,
        'paymentMethod': method,
        'shippingAddress': {
          'name': addr['name'] ?? '',
          'phone': addr['phone'] ?? '',
          'address': addr['address'] ?? '',
        },
        'status': 'pending',
        'createdAt': FieldValue.serverTimestamp(),
      });

      // 6. Clear the cart
      final batch = db.batch();
      for (final d in cartSnap.docs) {
        batch.delete(d.reference);
      }
      await batch.commit();

      if (!mounted) return;
      await _showSuccess(orderRef.id, total);
    } catch (e) {
      _snack('Error: $e');
    } finally {
      if (mounted) setState(() => _placing = false);
    }
  }

  Future<void> _showSuccess(String orderId, double total) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 32,
              backgroundColor: Colors.green,
              child: Icon(Icons.check, color: Colors.black, size: 36),
            ),
            const SizedBox(height: 16),
            const Text(
              'Order Successful!',
              style: TextStyle(color: AppColors.textLight, fontSize: 22),
            ),
            const SizedBox(height: 8),
            const Text(
              'Your order has been saved successfully.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textMuted),
            ),
            const SizedBox(height: 16),
            const Text(
              'Order ID',
              style: TextStyle(color: AppColors.textMuted),
            ),
            Text(
              orderId,
              style: const TextStyle(
                color: AppColors.textLight,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'TOTAL AMOUNT',
              style: TextStyle(color: AppColors.textMuted),
            ),
            Text(
              '\$${total.toStringAsFixed(2)}',
              style: const TextStyle(
                color: Colors.green,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(ctx);
                if (Navigator.canPop(context)) Navigator.pop(context);
              },
              child: const Text('Done'),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ref = CartService.ref;

    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0B),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B0B0B),
        elevation: 0,
        title: const Text(
          'Your Cart',
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        centerTitle: true,
      ),
      body: ref == null
          ? const Center(
              child: Text(
                'Please log in first.',
                style: TextStyle(color: AppColors.textMuted),
              ),
            )
          : StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream: ref.snapshots(),
              builder: (context, snap) {
                if (snap.hasError) {
                  return Center(
                    child: Text(
                      'Error: ${snap.error}',
                      style: const TextStyle(color: AppColors.textMuted),
                    ),
                  );
                }
                if (!snap.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.gold),
                  );
                }

                final docs = snap.data!.docs;
                if (docs.isEmpty) {
                  return const Center(
                    child: Text(
                      'Your cart is empty.',
                      style: TextStyle(color: AppColors.textMuted),
                    ),
                  );
                }

                double total = 0;
                for (final d in docs) {
                  total +=
                      (d['price'] as num).toDouble() *
                      (d['qty'] as num).toInt();
                }

                return Column(
                  children: [
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.all(20),
                        itemCount: docs.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, i) {
                          final d = docs[i];
                          final name = d['name'] as String;
                          final price = (d['price'] as num).toDouble();
                          final qty = (d['qty'] as num).toInt();

                          return Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: const Color(0xFF5C4A1E),
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        name,
                                        style: const TextStyle(
                                          color: AppColors.textLight,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '\$${(price * qty).toStringAsFixed(2)}',
                                        style: const TextStyle(
                                          color: AppColors.gold,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(
                                    Icons.remove,
                                    color: AppColors.gold,
                                  ),
                                  onPressed: () => CartService.changeQty(
                                    d.reference,
                                    qty,
                                    -1,
                                  ),
                                ),
                                Text(
                                  '$qty',
                                  style: const TextStyle(
                                    color: AppColors.textLight,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(
                                    Icons.add,
                                    color: AppColors.gold,
                                  ),
                                  onPressed: () => CartService.changeQty(
                                    d.reference,
                                    qty,
                                    1,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: SizedBox(
                          height: 52,
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _placing ? null : _checkout,
                            child: _placing
                                ? const SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : Text(
                                    'CHECKOUT  \$${total.toStringAsFixed(2)}',
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
    );
  }
}
