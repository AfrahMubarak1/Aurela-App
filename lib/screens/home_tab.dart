import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/product_service.dart';
import 'product_details_screen.dart';
import 'product_list_screen.dart';
import 'profile_screen.dart';

class HomeTab extends StatefulWidget {
  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {

  final ProductService productService =
      ProductService();

  final TextEditingController searchController =
      TextEditingController();

  List<Product> allProducts = [];

  bool isLoading = true;

  String searchText = "";

  @override
  void initState() {

    super.initState();

    loadProducts();
  }

  Future<void> loadProducts() async {

    productService
        .getProducts()
        .listen((products) {

      setState(() {

        allProducts = products;

        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {

    List<Product> featured =
        allProducts.take(6).toList();

    List<Product> displayProducts;

    if (searchText.isEmpty) {

      displayProducts = featured;

    } else {

      displayProducts = allProducts.where((product) {

        return product.name
            .toLowerCase()
            .contains(
              searchText.toLowerCase(),
            );

      }).toList();
    }

    return Scaffold(

      backgroundColor:
          Color(0xFFF7F0F8),

      body: isLoading

          ? Center(
              child: CircularProgressIndicator(
                color: Color(0xFFC49BCB),
              ),
            )

          : SafeArea(

              child: SingleChildScrollView(

                child: Padding(

                  padding: EdgeInsets.all(20),

                  child: Column(

                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      /// TOP
                      Row(

                        mainAxisAlignment:
                            MainAxisAlignment
                                .spaceBetween,

                        children: [

                          Column(

                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,

                            children: [

                              Text(

                                "Aurela",

                                style: TextStyle(

                                  fontSize: 38,

                                  fontWeight:
                                      FontWeight.bold,

                                  color: Color(
                                      0xFFC49BCB),
                                ),
                              ),

                              SizedBox(height: 6),

                              Text(

                                "Find your perfect style",

                                style: TextStyle(

                                  color: Colors.grey,

                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),

                          GestureDetector(

                            onTap: () {

                              Navigator.push(

                                context,

                                MaterialPageRoute(
                                  builder: (_) =>
                                      ProfileScreen(),
                                ),
                              );
                            },

                            child: CircleAvatar(

                              radius: 28,

                              backgroundColor:
                                  Colors.white,

                              child: Icon(

                                Icons.person,

                                size: 30,

                                color: Color(
                                    0xFFC49BCB),
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 25),

                      /// SEARCH
                      Container(

                        decoration: BoxDecoration(

                          color: Colors.white,

                          borderRadius:
                              BorderRadius.circular(
                                  20),

                          boxShadow: [

                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),

                        child: TextField(

                          controller:
                              searchController,

                          onChanged: (value) {

                            setState(() {

                              searchText = value;
                            });
                          },

                          decoration: InputDecoration(

                            hintText:
                                "Search fashion...",

                            prefixIcon: Icon(

                              Icons.search,

                              color: Color(
                                  0xFFC49BCB),
                            ),

                            border: InputBorder.none,

                            contentPadding:
                                EdgeInsets.symmetric(
                              vertical: 18,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 35),

                      /// CATEGORIES
                      Row(

                        mainAxisAlignment:
                            MainAxisAlignment
                                .spaceBetween,

                        children: [

                          Text(

                            "Categories",

                            style: TextStyle(

                              fontSize: 24,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          GestureDetector(

                            onTap: () {

                              Navigator.push(

                                context,

                                MaterialPageRoute(
                                  builder: (_) =>
                                      ProductListScreen(
                                    category: "All",
                                  ),
                                ),
                              );
                            },

                            child: Text(

                              "See All",

                              style: TextStyle(

                                color: Color(
                                    0xFFC49BCB),

                                fontWeight:
                                    FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 20),

                      SingleChildScrollView(

                        scrollDirection:
                            Axis.horizontal,

                        child: Row(

                          children: [

                            categoryCard(
                              "Men",
                              Icons.man,
                            ),

                            SizedBox(width: 14),

                            categoryCard(
                              "Women",
                              Icons.woman,
                            ),

                            SizedBox(width: 14),

                            categoryCard(
                              "Kids",
                              Icons.child_care,
                            ),

                            SizedBox(width: 14),

                            categoryCard(
                              "Accessories",
                              Icons.watch,
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 40),

                      /// PRODUCTS TITLE
                      Text(

                        searchText.isEmpty
                            ? "Featured"
                            : "Search Results",

                        style: TextStyle(

                          fontSize: 24,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 20),

                      /// GRID
                      GridView.builder(

                        shrinkWrap: true,

                        physics:
                            NeverScrollableScrollPhysics(),

                        itemCount:
                            displayProducts.length,

                        gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(

                          crossAxisCount: 2,

                          childAspectRatio: 0.68,

                          crossAxisSpacing: 16,

                          mainAxisSpacing: 16,
                        ),

                        itemBuilder:
                            (context, index) {

                          final product =
                              displayProducts[index];

                          return GestureDetector(

                            onTap: () {

                              Navigator.push(

                                context,

                                MaterialPageRoute(

                                  builder: (_) =>
                                      ProductDetailsScreen(

                                    product:
                                        product,

                                    heroTag:
                                        "home_$index",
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
                                    BorderRadius
                                        .circular(
                                            22),

                                boxShadow: [

                                  BoxShadow(
                                    color: Colors
                                        .black12,
                                    blurRadius: 10,
                                    offset:
                                        Offset(
                                            0,
                                            5),
                                  ),
                                ],
                              ),

                              child: Column(

                                crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,

                                children: [

                                  Expanded(

                                    child: Hero(

                                      tag:
                                          "home_$index",

                                      child:
                                          ClipRRect(

                                        borderRadius:
                                            BorderRadius.vertical(

                                          top: Radius
                                              .circular(
                                                  22),
                                        ),

                                        child:
                                            Image.network(

                                          product
                                              .imageUrl,

                                          width: double
                                              .infinity,

                                          fit: BoxFit
                                              .cover,
                                        ),
                                      ),
                                    ),
                                  ),

                                  Padding(

                                    padding:
                                        EdgeInsets
                                            .all(
                                                14),

                                    child:
                                        Column(

                                      crossAxisAlignment:
                                          CrossAxisAlignment
                                              .start,

                                      children: [

                                        Text(

                                          product
                                              .name,

                                          maxLines:
                                              1,

                                          overflow:
                                              TextOverflow
                                                  .ellipsis,

                                          style:
                                              TextStyle(

                                            fontSize:
                                                17,

                                            fontWeight:
                                                FontWeight
                                                    .bold,
                                          ),
                                        ),

                                        SizedBox(
                                            height:
                                                8),

                                        Text(

                                          "LKR ${product.price}",

                                          style:
                                              TextStyle(

                                            color:
                                                Color(
                                                    0xFFC49BCB),

                                            fontSize:
                                                16,

                                            fontWeight:
                                                FontWeight
                                                    .w700,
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
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Widget categoryCard(
    String title,
    IconData icon,
  ) {

    return GestureDetector(

      onTap: () {

        Navigator.push(

          context,

          MaterialPageRoute(

            builder: (_) =>
                ProductListScreen(
              category: title,
            ),
          ),
        );
      },

      child: Container(

        width: 110,

        padding: EdgeInsets.symmetric(
          vertical: 20,
        ),

        decoration: BoxDecoration(

          color: Colors.white,

          borderRadius:
              BorderRadius.circular(22),

          boxShadow: [

            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),

        child: Column(

          children: [

            CircleAvatar(

              radius: 28,

              backgroundColor:
                  Color(0xFFF5ECF6),

              child: Icon(

                icon,

                size: 30,

                color:
                    Color(0xFFC49BCB),
              ),
            ),

            SizedBox(height: 14),

            Text(

              title,

              textAlign: TextAlign.center,

              style: TextStyle(

                fontWeight:
                    FontWeight.bold,

                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}