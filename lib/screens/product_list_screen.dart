import 'package:flutter/material.dart';
import '../services/product_service.dart';
import '../models/product_model.dart';
import 'product_details_screen.dart';

class ProductListScreen extends StatelessWidget {
  final String category;

  ProductListScreen({required this.category});

  final ProductService productService = ProductService();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Color(0xFFF7F2F8),

      appBar: AppBar(
        backgroundColor: Color(0xFFF7F2F8),
        elevation: 0,

        title: Text(
          category == "All"
              ? "Products"
              : category,

          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),

      body: StreamBuilder<List<Product>>(

        stream: productService.getProducts(),

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData ||
              snapshot.data!.isEmpty) {
            return Center(
              child: Text("No products found"),
            );
          }

          List<Product> products =
              snapshot.data!;

          if (category != "All") {
            products = products.where((product) {
              return product.category ==
                  category;
            }).toList();
          }

          return GridView.builder(

            padding: EdgeInsets.all(18),

            gridDelegate:
                SliverGridDelegateWithFixedCrossAxisCount(

              crossAxisCount:
                  MediaQuery.of(context)
                              .size
                              .width >
                          900
                      ? 4
                      : 2,

              crossAxisSpacing: 18,
              mainAxisSpacing: 18,

              childAspectRatio: 0.78,
            ),

            itemCount: products.length,

            itemBuilder: (context, index) {

              final product =
                  products[index];

              return GestureDetector(

                onTap: () {
                  Navigator.push(
                    context,

                    MaterialPageRoute(
                      builder: (_) =>
                          ProductDetailsScreen(
                        product: product,
                        heroTag:
                            'grid_$index',
                      ),
                    ),
                  );
                },

                child: Container(

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius:
                        BorderRadius.circular(
                            24),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      Expanded(
                        flex: 7,

                        child: Hero(
                          tag: 'grid_$index',

                          child: ClipRRect(

                            borderRadius:
                                BorderRadius.vertical(
                              top: Radius.circular(
                                  24),
                            ),

                            child: Container(
                              color:
                                  Colors.white,

                              child:
                                  Image.network(
                                product.imageUrl,

                                width: double
                                    .infinity,

                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),

                      Expanded(
                        flex: 3,

                        child: Padding(
                          padding:
                              EdgeInsets.all(
                                  14),

                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,

                            mainAxisAlignment:
                                MainAxisAlignment
                                    .center,

                            children: [

                              Text(
                                product.name,

                                maxLines: 1,

                                overflow:
                                    TextOverflow
                                        .ellipsis,

                                style:
                                    TextStyle(
                                  fontSize: 17,
                                  fontWeight:
                                      FontWeight
                                          .bold,
                                ),
                              ),

                              SizedBox(
                                  height: 8),

                              Text(
                                "LKR ${product.price}",

                                style:
                                    TextStyle(
                                  fontSize: 16,
                                  color: Color(
                                      0xFFC8A2C8),

                                  fontWeight:
                                      FontWeight
                                          .w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}