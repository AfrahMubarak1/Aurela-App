import 'package:cloud_firestore/cloud_firestore.dart';

import 'cart_item_model.dart';

class OrderModel {

  final List<CartItem> items;

  final int totalPrice;

  final DateTime date;

  final String name;

  final String phone;

  final String address;

  final String city;

  final String paymentMethod;

  OrderModel({

    required this.items,

    required this.totalPrice,

    required this.date,

    required this.name,

    required this.phone,

    required this.address,

    required this.city,

    required this.paymentMethod,
  });

  factory OrderModel.fromFirestore(
    Map<String, dynamic> data,
  ) {

    return OrderModel(

      totalPrice:
          data['totalPrice'] ?? 0,

      date:
          (data['date'] as Timestamp)
              .toDate(),

      name:
          data['name'] ?? '',

      phone:
          data['phone'] ?? '',

      address:
          data['address'] ?? '',

      city:
          data['city'] ?? '',

      paymentMethod:
          data['paymentMethod'] ?? '',

      items:
          (data['items'] as List)
              .map((item) {

        return CartItem(

          id: item['id'],

          name: item['name'],

          price: item['price'],

          imageUrl:
              item['imageUrl'],

          quantity:
              item['quantity'],
        );

      }).toList(),
    );
  }
}