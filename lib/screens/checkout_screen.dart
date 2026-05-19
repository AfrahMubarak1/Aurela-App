import 'package:flutter/material.dart';

import '../models/cart_item_model.dart';
import '../services/cart_service.dart';
import '../services/order_service.dart';

class CheckoutScreen extends StatefulWidget {

  @override
  State<CheckoutScreen> createState() =>
      _CheckoutScreenState();
}

class _CheckoutScreenState
    extends State<CheckoutScreen> {

  final CartService cartService =
      CartService();

  final OrderService orderService =
      OrderService();

  final nameController =
      TextEditingController();

  final phoneController =
      TextEditingController();

  final addressController =
      TextEditingController();

  final cityController =
      TextEditingController();

  String paymentMethod =
      "Cash on Delivery";

  bool isLoading = false;

  int calculateTotal(
    List<CartItem> items,
  ) {

    int total = 0;

    for (var item in items) {

      total +=
          item.price *
              item.quantity;
    }

    return total;
  }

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

          "Checkout",

          style: TextStyle(
            color: Colors.black,
          ),
        ),
      ),

      body:
          StreamBuilder<List<CartItem>>(

        stream:
            cartService.getCartItems(),

        builder:
            (context, snapshot) {

          if (!snapshot.hasData) {

            return const Center(

              child:
                  CircularProgressIndicator(),
            );
          }

          final items =
              snapshot.data!;

          final total =
              calculateTotal(items);

          return SingleChildScrollView(

            padding:
                const EdgeInsets.all(
                    20),

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

              children: [

                const Text(

                  "Delivery Details",

                  style: TextStyle(

                    fontSize: 24,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(
                    height: 20),

                buildField(
                  "Full Name",
                  nameController,
                ),

                const SizedBox(
                    height: 16),

                buildField(
                  "Phone Number",
                  phoneController,
                ),

                const SizedBox(
                    height: 16),

                buildField(
                  "Address",
                  addressController,
                ),

                const SizedBox(
                    height: 16),

                buildField(
                  "City",
                  cityController,
                ),

                const SizedBox(
                    height: 35),

                const Text(

                  "Payment Method",

                  style: TextStyle(

                    fontSize: 24,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(
                    height: 18),

                Container(

                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 20,
                  ),

                  decoration:
                      BoxDecoration(

                    color: Colors.white,

                    borderRadius:
                        BorderRadius.circular(
                            18),
                  ),

                  child:
                      DropdownButtonHideUnderline(

                    child:
                        DropdownButton<String>(

                      value:
                          paymentMethod,

                      isExpanded: true,

                      items: [

                        "Cash on Delivery",

                        "Card Payment",
                      ].map((method) {

                        return DropdownMenuItem(

                          value: method,

                          child:
                              Text(method),
                        );

                      }).toList(),

                      onChanged: (value) {

                        setState(() {

                          paymentMethod =
                              value!;
                        });
                      },
                    ),
                  ),
                ),

                const SizedBox(
                    height: 40),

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

                        fontSize: 26,

                        fontWeight:
                            FontWeight.bold,

                        color:
                            Color(0xFFC8A2C8),
                      ),
                    ),
                  ],
                ),

                const SizedBox(
                    height: 40),

                SizedBox(

                  width:
                      double.infinity,

                  height: 62,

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

                      shape:
                          RoundedRectangleBorder(

                        borderRadius:
                            BorderRadius.circular(
                                20),
                      ),
                    ),

                    onPressed:
                        isLoading
                            ? null
                            : () async {

                                if (nameController
                                        .text
                                        .isEmpty ||
                                    phoneController
                                        .text
                                        .isEmpty ||
                                    addressController
                                        .text
                                        .isEmpty ||
                                    cityController
                                        .text
                                        .isEmpty) {

                                  ScaffoldMessenger.of(
                                          context)
                                      .showSnackBar(

                                    const SnackBar(

                                      content: Text(
                                        "Please fill all fields",
                                      ),
                                    ),
                                  );

                                  return;
                                }

                                setState(() {

                                  isLoading =
                                      true;
                                });

                                await orderService
                                    .addOrder(

                                  items: items,

                                  totalPrice:
                                      total,

                                  name:
                                      nameController
                                          .text,

                                  phone:
                                      phoneController
                                          .text,

                                  address:
                                      addressController
                                          .text,

                                  city:
                                      cityController
                                          .text,

                                  paymentMethod:
                                      paymentMethod,
                                );

                                await cartService
                                    .clearCart();

                                setState(() {

                                  isLoading =
                                      false;
                                });

                                showDialog(

                                  context:
                                      context,

                                  builder: (_) {

                                    return AlertDialog(

                                      title:
                                          const Text(
                                        "Order Successful 🎉",
                                      ),

                                      content:
                                          const Text(
                                        "Your order has been placed successfully.",
                                      ),

                                      actions: [

                                        TextButton(

                                          onPressed:
                                              () {

                                            Navigator.pop(
                                                context);

                                            Navigator.pop(
                                                context);
                                          },

                                          child:
                                              const Text(
                                            "OK",
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },

                    child:
                        isLoading

                            ? const CircularProgressIndicator(
                                color:
                                    Colors.white,
                              )

                            : const Text(

                                "Place Order",

                                style:
                                    TextStyle(

                                  fontSize:
                                      20,

                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget buildField(

    String hint,

    TextEditingController
        controller,
  ) {

    return TextField(

      controller: controller,

      decoration:
          InputDecoration(

        hintText: hint,

        filled: true,

        fillColor: Colors.white,

        border:
            OutlineInputBorder(

          borderRadius:
              BorderRadius.circular(
                  18),

          borderSide:
              BorderSide.none,
        ),
      ),
    );
  }
}
