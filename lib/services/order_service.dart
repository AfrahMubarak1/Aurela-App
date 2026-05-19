import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart'; // 🔥 ADDED

import '../models/cart_item_model.dart';
import '../models/order_model.dart';

class OrderService extends ChangeNotifier {

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  /// ADD ORDER TO FIRESTORE
  Future<void> addOrder({

    required List<CartItem> items,

    required int totalPrice,

    required String name,

    required String phone,

    required String address,

    required String city,

    required String paymentMethod,
  }) async {

    final user = FirebaseAuth.instance.currentUser; // 🔥 ADDED

    await _firestore
        .collection('orders')
        .add({

      'userId': user!.uid, // 🔥 ADDED (IMPORTANT)

      'name': name,

      'phone': phone,

      'address': address,

      'city': city,

      'paymentMethod':
          paymentMethod,

      'totalPrice':
          totalPrice,

      'date':
          Timestamp.now(),

      'items': items.map((item) {

        return {

          'id': item.id,

          'name': item.name,

          'price': item.price,

          'imageUrl':
              item.imageUrl,

          'quantity':
              item.quantity,
        };

      }).toList(),
    });
  }

  /// GET ORDERS
  Stream<List<OrderModel>>
      getOrders() {

    final user = FirebaseAuth.instance.currentUser; // 🔥 ADDED

    return _firestore

        .collection('orders')

        .where( // 🔥 ADDED FILTER
          'userId',
          isEqualTo: user!.uid,
        )

        .orderBy(
          'date',
          descending: true,
        )

        .snapshots()

        .map((snapshot) {

      return snapshot.docs.map((doc) {

        final data = doc.data();

        return OrderModel.fromFirestore(
          data,
        );

      }).toList();
    });
  }
}