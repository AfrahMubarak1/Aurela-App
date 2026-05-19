import 'package:flutter/material.dart';

import '../models/cart_item_model.dart';
import '../services/cart_service.dart';

import 'checkout_screen.dart';
import 'order_history_screen.dart';

class CartScreen extends StatelessWidget {

  final CartService cartService =
      CartService();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFFF6F0F7),

      appBar: AppBar(

        backgroundColor:
            const Color(0xFFF6F0F7),

        elevation: 0,

        title: const Text(

          "My Cart",

          style: TextStyle(

            color: Colors.black,

            fontWeight:
                FontWeight.bold,
          ),
        ),

        actions: [

          IconButton(

            onPressed: () {

              Navigator.push(

                context,

                MaterialPageRoute(

                  builder: (_) =>
                      OrderHistoryScreen(),
                ),
              );
            },

            icon: const Icon(

              Icons.receipt_long,

              color: Colors.black,
            ),
          ),
        ],
      ),

      body:
          StreamBuilder<List<CartItem>>(

        stream:
            cartService.getCartItems(),

        builder:
            (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Center(

              child:
                  CircularProgressIndicator(),
            );
          }

          final items =
              snapshot.data ?? [];

          if (items.isEmpty) {

            return const Center(

              child: Text(

                "Your cart is empty",

                style: TextStyle(
                  fontSize: 18,
                ),
              ),
            );
          }

          int total = 0;

          for (var item in items) {

            total +=
                item.price *
                    item.quantity;
          }

          return Column(

            children: [

              Expanded(

                child: ListView.builder(

                  padding:
                      const EdgeInsets.all(
                          20),

                  itemCount:
                      items.length,

                  itemBuilder:
                      (context, index) {

                    final item =
                        items[index];

                    return Container(

                      margin:
                          const EdgeInsets.only(
                              bottom: 18),

                      padding:
                          const EdgeInsets.all(
                              14),

                      decoration:
                          BoxDecoration(

                        color:
                            Colors.white,

                        borderRadius:
                            BorderRadius.circular(
                                24),
                      ),

                      child: Row(

                        children: [

                          ClipRRect(

                            borderRadius:
                                BorderRadius.circular(
                                    18),

                            child:
                                Image.network(

                              item.imageUrl,

                              width: 90,

                              height: 110,

                              fit:
                                  BoxFit.cover,
                            ),
                          ),

                          const SizedBox(
                              width: 16),

                          Expanded(

                            child: Column(

                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,

                              children: [

                                Text(

                                  item.name,

                                  style:
                                      const TextStyle(

                                    fontSize:
                                        20,

                                    fontWeight:
                                        FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(
                                    height: 10),

                                Text(

                                  "LKR ${item.price}",

                                  style:
                                      const TextStyle(

                                    color:
                                        Color(0xFFC8A2C8),

                                    fontWeight:
                                        FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(
                                    height: 10),

                                Row(

                                  children: [

                                    IconButton(

                                      onPressed:
                                          () {

                                        cartService
                                            .decreaseQuantity(
                                          item,
                                        );
                                      },

                                      icon:
                                          const Icon(

                                        Icons
                                            .remove_circle_outline,
                                      ),
                                    ),

                                    Text(
                                      "${item.quantity}",
                                    ),

                                    IconButton(

                                      onPressed:
                                          () {

                                        cartService
                                            .increaseQuantity(
                                          item,
                                        );
                                      },

                                      icon:
                                          const Icon(

                                        Icons
                                            .add_circle_outline,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          IconButton(

                            onPressed:
                                () {

                              cartService
                                  .removeFromCart(
                                item.id,
                              );
                            },

                            icon: const Icon(

                              Icons.delete,

                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              Container(

                padding:
                    const EdgeInsets.all(
                        24),

                decoration:
                    const BoxDecoration(

                  color: Colors.white,

                  borderRadius:
                      BorderRadius.vertical(

                    top:
                        Radius.circular(
                            30),
                  ),
                ),

                child: Column(

                  children: [

                    Row(

                      mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,

                      children: [

                        const Text(

                          "Total",

                          style: TextStyle(

                            fontSize: 24,

                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        Text(

                          "LKR $total",

                          style:
                              const TextStyle(

                            fontSize: 24,

                            fontWeight:
                                FontWeight.bold,

                            color:
                                Color(0xFFC8A2C8),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(
                        height: 24),

                    SizedBox(

                      width:
                          double.infinity,

                      height: 60,

                      child:
                          ElevatedButton(

                        style:
                            ElevatedButton
                                .styleFrom(

                          backgroundColor:
                              const Color(
                                  0xFFC8A2C8),

                          foregroundColor:
                              Colors.white,
                        ),

                        onPressed: () {

                          Navigator.push(

                            context,

                            MaterialPageRoute(

                              builder: (_) =>
                                  CheckoutScreen(),
                            ),
                          );
                        },

                        child: const Text(

                          "Checkout",

                          style: TextStyle(

                            fontSize: 18,

                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}