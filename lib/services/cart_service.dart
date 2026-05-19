import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../models/cart_item_model.dart';
import '../models/product_model.dart';

class CartService extends ChangeNotifier {

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  String get userId =>
      _auth.currentUser!.uid;

  /// ADD TO CART
  Future<void> addToCart(
    Product product,
  ) async {

    final cartRef = _firestore
        .collection('users')
        .doc(userId)
        .collection('cart')
        .doc(product.id);

    final doc = await cartRef.get();

    if (doc.exists) {

      int currentQty =
          doc['quantity'];

      await cartRef.update({

        'quantity':
            currentQty + 1,
      });

    } else {

      await cartRef.set({

        'id': product.id,

        'name': product.name,

        'price': product.price,

        'imageUrl':
            product.imageUrl,

        'quantity': 1,
      });
    }
  }

  /// GET CART
  Stream<List<CartItem>>
      getCartItems() {

    return _firestore

        .collection('users')

        .doc(userId)

        .collection('cart')

        .snapshots()

        .map((snapshot) {

      return snapshot.docs.map((doc) {

        final data = doc.data();

        return CartItem(

          id: data['id'],

          name: data['name'],

          price: data['price'],

          imageUrl:
              data['imageUrl'],

          quantity:
              data['quantity'],
        );

      }).toList();
    });
  }

  /// REMOVE
  Future<void> removeFromCart(
    String id,
  ) async {

    await _firestore

        .collection('users')

        .doc(userId)

        .collection('cart')

        .doc(id)

        .delete();
  }

  /// INCREASE
  Future<void> increaseQuantity(
    CartItem item,
  ) async {

    await _firestore

        .collection('users')

        .doc(userId)

        .collection('cart')

        .doc(item.id)

        .update({

      'quantity':
          item.quantity + 1,
    });
  }

  /// DECREASE
  Future<void> decreaseQuantity(
    CartItem item,
  ) async {

    if (item.quantity > 1) {

      await _firestore

          .collection('users')

          .doc(userId)

          .collection('cart')

          .doc(item.id)

          .update({

        'quantity':
            item.quantity - 1,
      });

    } else {

      await removeFromCart(
        item.id,
      );
    }
  }

  /// CLEAR CART
  Future<void> clearCart() async {

    final snapshot = await _firestore

        .collection('users')

        .doc(userId)

        .collection('cart')

        .get();

    for (var doc in snapshot.docs) {

      await doc.reference.delete();
    }
  }
}