import 'package:flutter/material.dart';

import '../models/product_model.dart';
import '../services/product_service.dart';

import 'profile_screen.dart';
import 'cart_screen.dart';
import 'product_details_screen.dart';

class HomeScreen extends StatefulWidget {

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  final productService =
      ProductService();

  final TextEditingController
      searchController =
      TextEditingController();

  String selectedCategory =
      "All";

  String searchText = "";

  final List<String>
      categories = [

    "All",
    "Women",
    "Men",
    "Kids",
    "Accessories",
  ];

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

          "Aurela",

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
                      CartScreen(),
                ),
              );
            },

            icon: const Icon(

              Icons.shopping_bag_outlined,

              color: Colors.black,
            ),
          ),

          IconButton(

            onPressed: () {

              Navigator.push(

                context,

                MaterialPageRoute(

                  builder: (_) =>
                      ProfileScreen(),
                ),
              );
            },

            icon: const Icon(

              Icons.person_outline,

              color: Colors.black,
            ),
          ),
        ],
      ),

      body: StreamBuilder<List<Product>>(

        stream:
            productService
                .getProducts(),

        builder:
            (context, snapshot) {

          if (!snapshot.hasData) {

            return const Center(

              child:
                  CircularProgressIndicator(),
            );
          }

          List<Product> allProducts =
              snapshot.data!;

          /// SEARCH FILTER
          if (searchText
              .isNotEmpty) {

            allProducts = allProducts
                .where((product) {

              return product.name
                  .toLowerCase()
                  .contains(
                    searchText
                        .toLowerCase(),
                  );

            }).toList();
          }

          /// CATEGORY FILTER
          if (selectedCategory !=
              "All") {

            allProducts = allProducts
                .where((product) {

              return product.category
                      .toLowerCase() ==
                  selectedCategory
                      .toLowerCase();

            }).toList();
          }

          /// FEATURED PRODUCTS
          List<Product>
              displayedProducts =
              allProducts;

          /// RANDOM ONLY HOME
          if (selectedCategory ==
                  "All" &&
              searchText.isEmpty) {

            displayedProducts =
                List.from(allProducts);

            displayedProducts
                .shuffle();

            displayedProducts =
                displayedProducts
                    .take(6)
                    .toList();
          }

          return SingleChildScrollView(

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

              children: [

                const SizedBox(
                    height: 10),

                /// SEARCH BAR
                Padding(

                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 20,
                  ),

                  child: TextField(

                    controller:
                        searchController,

                    onChanged:
                        (value) {

                      setState(() {

                        searchText =
                            value;
                      });
                    },

                    decoration:
                        InputDecoration(

                      hintText:
                          "Search products...",

                      prefixIcon:
                          const Icon(
                        Icons.search,
                      ),

                      filled: true,

                      fillColor:
                          Colors.white,

                      border:
                          OutlineInputBorder(

                        borderRadius:
                            BorderRadius.circular(
                                20),

                        borderSide:
                            BorderSide.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                    height: 25),

                /// CATEGORIES
                SizedBox(

                  height: 45,

                  child: ListView.builder(

                    scrollDirection:
                        Axis.horizontal,

                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 20,
                    ),

                    itemCount:
                        categories.length,

                    itemBuilder:
                        (context, index) {

                      final category =
                          categories[index];

                      final isSelected =
                          selectedCategory ==
                              category;

                      return GestureDetector(

                        onTap: () {

                          setState(() {

                            selectedCategory =
                                category;
                          });
                        },

                        child: Container(

                          margin:
                              const EdgeInsets.only(
                                  right: 12),

                          padding:
                              const EdgeInsets.symmetric(

                            horizontal: 20,

                            vertical: 12,
                          ),

                          decoration:
                              BoxDecoration(

                            color:
                                isSelected

                                    ? const Color(
                                        0xFFC8A2C8)

                                    : Colors.white,

                            borderRadius:
                                BorderRadius.circular(
                                    20),
                          ),

                          child: Text(

                            category,

                            style:
                                TextStyle(

                              color:
                                  isSelected

                                      ? Colors.white

                                      : Colors.black,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(
                    height: 30),

                /// TITLE
                Padding(

                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 20,
                  ),

                  child: Text(

                    searchText.isNotEmpty

                        ? "Search Results"

                        : selectedCategory ==
                                "All"

                            ? "Featured"

                            : selectedCategory,

                    style:
                        const TextStyle(

                      fontSize: 24,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(
                    height: 20),

                /// NO RESULTS
                if (displayedProducts
                    .isEmpty)

                  const Padding(

                    padding:
                        EdgeInsets.all(40),

                    child: Center(

                      child: Text(

                        "No products found",

                        style: TextStyle(
                          fontSize: 18,
                        ),
                      ),
                    ),
                  )

                else

                /// PRODUCTS GRID
                GridView.builder(

                  shrinkWrap: true,

                  physics:
                      const NeverScrollableScrollPhysics(),

                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 20,
                  ),

                  itemCount:
                      displayedProducts.length,

                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(

                    crossAxisCount: 2,

                    childAspectRatio: 0.62,

                    crossAxisSpacing: 16,

                    mainAxisSpacing: 16,
                  ),

                  itemBuilder:
                      (context, index) {

                    final product =
                        displayedProducts[
                            index];

                    return GestureDetector(

                      onTap: () {

                        Navigator.push(

                          context,

                          MaterialPageRoute(

                            builder: (_) =>
                                ProductDetailsScreen(

                              product: product,

                              heroTag:
                                  "product$index",
                            ),
                          ),
                        );
                      },

                      child: Container(

                        decoration:
                            BoxDecoration(

                          color:
                              Colors.white,

                          borderRadius:
                              BorderRadius.circular(
                                  24),
                        ),

                        child: Column(

                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                          children: [

                            Expanded(

                              child:
                                  Hero(

                                tag:
                                    "product$index",

                                child:
                                    ClipRRect(

                                  borderRadius:
                                      const BorderRadius.vertical(

                                    top:
                                        Radius.circular(
                                            24),
                                  ),

                                  child:
                                      Image.network(

                                    product.imageUrl,

                                    width:
                                        double.infinity,

                                    fit:
                                        BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),

                            Padding(

                              padding:
                                  const EdgeInsets.all(
                                      14),

                              child:
                                  Column(

                                crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,

                                children: [

                                  Text(

                                    product.name,

                                    style:
                                        const TextStyle(

                                      fontSize:
                                          16,

                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(
                                      height: 6),

                                  Text(

                                    "LKR ${product.price}",

                                    style:
                                        const TextStyle(

                                      color:
                                          Color(0xFFC8A2C8),

                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(
                    height: 30),
              ],
            ),
          );
        },
      ),
    );
  }
}