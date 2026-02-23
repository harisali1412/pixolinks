import 'package:flutter/material.dart';
import 'package:pixolinks/features/products/category_page.dart';
import 'package:provider/provider.dart';
import 'package:pixolinks/features/products/product_card.dart';
import 'package:pixolinks/features/wishlist/wishlist_manager.dart';
import 'package:pixolinks/features/wishlist/wishlist_page.dart';

class ProductsPage extends StatelessWidget {
  final List<Map<String, String>> products;

  const ProductsPage({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    final wishlist = Provider.of<WishlistManager>(context);

    /// ORDERED CATEGORIES
    final List<String> orderedCategories = [
      "Cushions",
      "Apron",
      "Frame",
      "Bags",
      "Mug",
      "Cap Print",
      "Hoodies",
      "Custom Tshirts",
      "Anime Tshirt",
      "Cartoon Tshirt",
      "Developers Tshirt",
      "Girls Tshirt",
      "Boys Tshirt",
      "Bear Tshirt",
    ];

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("All Products"),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.favorite_border),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const WishlistPage()),
                  );
                },
              ),
              if (wishlist.wishlistItems.isNotEmpty)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      wishlist.wishlistItems.length.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),

      /// ================= BODY =================
      body: SingleChildScrollView(
        child: Column(
          children: orderedCategories.map((categoryName) {
            
            /// FILTER PRODUCTS BY CATEGORY
            final categoryProducts = products
                .where((p) => p["category"] == categoryName)
                .toList();

            if (categoryProducts.isEmpty) {
              return const SizedBox(); // Skip empty category
            }

            /// Show only 2 preview products
            final previewProducts = categoryProducts.length > 2
                ? categoryProducts.sublist(0, 2)
                : categoryProducts;

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// CATEGORY TITLE + SEE MORE
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          categoryName,
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => CategoryPage(
                                  categoryName: categoryName,
                                  products: categoryProducts,
                                ),
                              ),
                            );
                          },
                          child: const Text("See More"),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  /// PRODUCTS GRID (2 ITEMS)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: previewProducts.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.65,
                      ),
                      itemBuilder: (context, index) {
                        return ProductCard(
                          product: previewProducts[index],
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),

      /// ================= BOTTOM NAV =================
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1, // Products tab active
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(context, '/home');
              break;
            case 1:
              break; // Already on products
            case 2:
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const WishlistPage()),
              );
              break;
            case 3:
              Navigator.pushReplacementNamed(context, '/profile');
              break;
          }
        },
        items: [
          const BottomNavigationBarItem(
              icon: Icon(Icons.home), label: "Home"),
          const BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag_outlined),
              label: "Products"),
          BottomNavigationBarItem(
            icon: Stack(
              children: [
                const Icon(Icons.favorite_border),
                if (wishlist.wishlistItems.isNotEmpty)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      padding: const EdgeInsets.all(3),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${wishlist.wishlistItems.length}',
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            label: "Wishlist",
          ),
          const BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: "Profile"),
        ],
      ),
    );
  }
}
