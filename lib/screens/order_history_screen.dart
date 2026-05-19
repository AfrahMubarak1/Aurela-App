import 'package:flutter/material.dart';

import '../services/order_service.dart';
import '../models/order_model.dart';

class OrderHistoryScreen
    extends StatelessWidget {

  final OrderService orderService =
      OrderService();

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

          "Order History",

          style: TextStyle(

            color: Colors.black,

            fontWeight:
                FontWeight.bold,
          ),
        ),
      ),

      body:
          StreamBuilder<List<OrderModel>>(

        stream:
            orderService.getOrders(),

        builder:
            (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Center(

              child:
                  CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData ||
              snapshot.data!.isEmpty) {

            return const Center(

              child: Text(

                "No orders yet",

                style: TextStyle(

                  fontSize: 18,

                  color: Colors.grey,
                ),
              ),
            );
          }

          final orders =
              snapshot.data!;

          return ListView.builder(

            padding:
                const EdgeInsets.all(
                    20),

            itemCount:
                orders.length,

            itemBuilder:
                (context, index) {

              final order =
                  orders[index];

              return Container(

                margin:
                    const EdgeInsets.only(
                        bottom: 20),

                padding:
                    const EdgeInsets.all(
                        20),

                decoration:
                    BoxDecoration(

                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(
                          24),

                  boxShadow: [

                    BoxShadow(
                      color:
                          Colors.black12,

                      blurRadius: 10,

                      offset:
                          const Offset(
                              0,
                              4),
                    ),
                  ],
                ),

                child: Column(

                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    Text(

                      "Order #${index + 1}",

                      style:
                          const TextStyle(

                        fontSize: 22,

                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),

                    const SizedBox(
                        height: 8),

                    Text(

                      "${order.date.day}/${order.date.month}/${order.date.year}",

                      style:
                          const TextStyle(

                        color:
                            Colors.grey,
                      ),
                    ),

                    const SizedBox(
                        height: 20),

                    ...order.items.map(

                      (item) {

                        return Padding(

                          padding:
                              const EdgeInsets.only(
                                  bottom:
                                      12),

                          child: Row(

                            children: [

                              ClipRRect(

                                borderRadius:
                                    BorderRadius.circular(
                                        12),

                                child:
                                    Image.network(

                                  item.imageUrl,

                                  width: 60,

                                  height: 70,

                                  fit: BoxFit
                                      .cover,
                                ),
                              ),

                              const SizedBox(
                                  width:
                                      14),

                              Expanded(

                                child:
                                    Column(

                                  crossAxisAlignment:
                                      CrossAxisAlignment
                                          .start,

                                  children: [

                                    Text(

                                      item.name,

                                      style:
                                          const TextStyle(

                                        fontWeight:
                                            FontWeight.bold,
                                      ),
                                    ),

                                    Text(

                                      "Qty: ${item.quantity}",
                                    ),
                                  ],
                                ),
                              ),

                              Text(

                                "LKR ${item.price}",

                                style:
                                    const TextStyle(

                                  color: Color(
                                      0xFFC8A2C8),

                                  fontWeight:
                                      FontWeight
                                          .bold,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                    const Divider(
                      height: 30,
                    ),

                    Row(

                      mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,

                      children: [

                        const Text(

                          "Total",

                          style:
                              TextStyle(

                            fontSize:
                                18,

                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),

                        Text(

                          "LKR ${order.totalPrice}",

                          style:
                              const TextStyle(

                            fontSize: 20,

                            color: Color(
                                0xFFC8A2C8),

                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}