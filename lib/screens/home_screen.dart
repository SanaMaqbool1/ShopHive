
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/cart_service.dart';
import 'cart_screen.dart';
import 'product_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final CartService cartService = CartService();

  final Color black = const Color(0xFF191919);
  final Color red = const Color(0xFF800020);
  final Color gold = const Color(0xFFD4AF75);

  final List<Product> products = [
    Product(
      id: 1,
      name: "Smart Watch",
      description: "Modern smart watch with fitness tracking features.",
      price: 3500,
      image:
          "https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500",
    ),
    Product(
      id: 2,
      name: "Headphones",
      description: "Premium wireless headphones with clear sound.",
      price: 2800,
     image:
           "https://images.unsplash.com/photo-1546435770-a3e426bf472b?w=800",
    ),
    Product(
      id: 3,
      name: "Fashion Sneakers",
      description: "Stylish and comfortable sports sneakers.",
      price: 4500,
      image:
          "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500",
    ),
    Product(
      id: 4,
      name: "Smart Phone",
      description: "Modern smartphone with beautiful design.",
      price: 25000,
      image:
          "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=500",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFF7F5F2),

        // APP BAR
        appBar: AppBar(
          title: Text(
            'ShopHive',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 25,
              letterSpacing: 1.5,
              color: gold,
            ),
          ),
          backgroundColor: black,
          foregroundColor: Colors.white,
          elevation: 3,
          actions: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CartScreen(
                      cartService: cartService,
                    ),
                  ),
                );
              },
              icon: Icon(
                Icons.shopping_cart_outlined,
                color: gold,
              ),
            ),
          ],
        ),

        // BODY
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // SEARCH BAR
                TextField(
                  decoration: InputDecoration(
                    hintText: "Search products...",
                    prefixIcon: Icon(
                      Icons.search,
                      color: red,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide(color: gold),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: const BorderSide(
                        color: Color(0xFFE4D8C5),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                // SALES BANNER
                Container(
                  width: double.infinity,
                  height: 155,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      colors: [
                        black,
                        red,
                        const Color(0xFF4A0015),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: red.withOpacity(0.2),
                        blurRadius: 12,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'EXCLUSIVE COLLECTION',
                        style: TextStyle(
                          fontSize: 12,
                          letterSpacing: 3,
                          color: gold,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Sales Offer!',
                        style: TextStyle(
                          fontSize: 27,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Get up to 30% discount',
                        style: TextStyle(
                          fontSize: 19,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'On orders above Rs. 5000',
                        style: TextStyle(
                          fontSize: 14,
                          color: gold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 22),

                // CATEGORIES
                Text(
                  'Categories',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: black,
                  ),
                ),

                const SizedBox(height: 15),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    categoryItems(
                      Icons.watch,
                      "Smart Watch",
                    ),
                    categoryItems(
                      Icons.headphones,
                      "Audio",
                    ),
                    categoryItems(
                      Icons.checkroom,
                      "Fashion",
                    ),
                    categoryItems(
                      Icons.phone_android,
                      "Phones",
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                // FEATURED PRODUCTS
                Text(
                  'Featured Products',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: black,
                  ),
                ),

                const SizedBox(height: 15),

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: products.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.55,
                  ),

                  itemBuilder: (context, index) {
                    Product product = products[index];

                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: const Color(0xFFE8DDCC),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),

                      child: Padding(
                        padding: const EdgeInsets.all(9),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [

                            // PRODUCT IMAGE
                            Expanded(
                              child: ClipRRect(
                                borderRadius:
                                    BorderRadius.circular(15),
                                child: Image.network(
                                  product.image,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  errorBuilder:
                                      (context, error, stackTrace) {
                                    return Center(
                                      child: Icon(
                                        Icons.image_not_supported,
                                        color: red,
                                        size: 40,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),

                            const SizedBox(height: 9),

                            // PRODUCT NAME
                            Text(
                              product.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: black,
                              ),
                            ),

                            const SizedBox(height: 5),

                            // PRODUCT PRICE
                            Text(
                              "Rs. ${product.price.toStringAsFixed(0)}",
                              style: TextStyle(
                                color: red,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 8),

                            // ADD TO CART BUTTON
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: red,
                                  foregroundColor: Colors.white,
                                  elevation: 2,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(10),
                                  ),
                                ),
                                onPressed: () {
                                  cartService.addToCart(product);

                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    SnackBar(
                                      backgroundColor: black,
                                      behavior:
                                          SnackBarBehavior.floating,
                                      margin:
                                          const EdgeInsets.all(15),
                                      content: Text(
                                        "${product.name} added to cart",
                                        style: TextStyle(
                                          color: gold,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                                child: const Text("Add to Cart"),
                              ),
                            ),

                            // VIEW DETAILS BUTTON
                            SizedBox(
                              width: double.infinity,
                              child: TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          ProductDetailScreen(
                                        product: product,
                                        cartService: cartService,
                                      ),
                                    ),
                                  );
                                },
                                child: Text(
                                  "View Details",
                                  style: TextStyle(
                                    color: red,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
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

        // BOTTOM NAVIGATION
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: black,
          currentIndex: 0,
          selectedItemColor: gold,
          unselectedItemColor: Colors.white70,
          onTap: (index) {
            if (index == 2) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CartScreen(
                    cartService: cartService,
                  ),
                ),
              );
            }
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.category),
              label: "Categories",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart),
              label: "Cart",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }

  // CATEGORY ITEMS
  Widget categoryItems(IconData icon, String name) {
    return Column(
      children: [
        CircleAvatar(
          radius: 29,
          backgroundColor: black,
          child: Icon(
            icon,
            color: gold,
            size: 28,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          name,
          style: TextStyle(
            color: black,
            fontWeight: FontWeight.w600,
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}
