import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CartService {
  CartService._();

  static CollectionReference<Map<String, dynamic>>? get ref {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return null;
    return FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('cart');
  }

  static Future<void> addItem({
    required String name,
    required double price,
  }) async {
    final col = ref;
    if (col == null) return;

    final existing = await col.where('name', isEqualTo: name).limit(1).get();

    if (existing.docs.isNotEmpty) {
      await existing.docs.first.reference.update({
        'qty': FieldValue.increment(1),
      });
    } else {
      await col.add({'name': name, 'price': price, 'qty': 1});
    }
  }

  static Future<void> changeQty(
    DocumentReference reference,
    int currentQty,
    int delta,
  ) async {
    final newQty = currentQty + delta;

    if (newQty <= 0) {
      await reference.delete();
    } else {
      await reference.update({'qty': newQty});
    }
  }

  /// Cart-ka oo dhan tirtir.
  static Future<void> clear() async {
    final col = ref;
    if (col == null) return;

    final snap = await col.get();
    final batch = FirebaseFirestore.instance.batch();
    for (final d in snap.docs) {
      batch.delete(d.reference);
    }
    await batch.commit();
  }
}
