import 'package:flutter/material.dart';
import 'package:pixolinks/features/cart/cart_manager.dart';
import 'package:pixolinks/features/cart/cart_page.dart';
import 'package:pixolinks/features/orders/order_history_page.dart';
import 'package:pixolinks/features/orders/order_status_page.dart';
import 'package:pixolinks/features/products/products_data.dart';
import 'package:pixolinks/features/profile/portfolio.dart';
import 'package:pixolinks/features/search/search_page.dart';
import 'package:provider/provider.dart';
import 'package:pixolinks/features/home/home_screen.dart';
import 'package:pixolinks/features/wishlist/wishlist_page.dart';
import 'package:pixolinks/features/profile/profile_page.dart';
import 'package:pixolinks/features/wishlist/wishlist_manager.dart';
import 'package:pixolinks/features/products/category_page.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int currentIndex = 0;

  final List<String> titles = ["Home", "Search", "Wishlist", "My Profile"];

  final List<Widget> screens = [
    const HomeScreen(),
    const SearchPage(),
    const WishlistPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    final wishlist = Provider.of<WishlistManager>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      // ---------------- APP BAR ---------------- //
      appBar: AppBar(
        title: Text(titles[currentIndex]),
        centerTitle: true,

        actions: [
          /// WISHLIST ICON
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.favorite, color: Colors.red),
                onPressed: () {
                  setState(() => currentIndex = 2);
                },
              ),
              if (wishlist.wishlistItems.isNotEmpty)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${wishlist.wishlistItems.length}',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ),
            ],
          ),

          /// CART ICON
          Consumer<CartManager>(
            builder: (context, cart, child) {
              return Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CartPage()),
                      );
                    },
                  ),
                  if (cart.totalItems > 0)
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
                          cart.totalItems.toString(),
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),

      // ---------------- DRAWER ---------------- //
      drawer: Drawer(
        child: Container(
          color: isDark ? Colors.black : Colors.white,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(
                  color: Theme.of(context).disabledColor,
                ),
                child: Center(
                  child: Image.asset(
                    isDark
                        ? "assets/logo/lightpixolinks.png"
                        : "assets/logo/darkpixolinks.png",
                    height: 100,
                  ),
                ),
              ),

              /// HOME
              ListTile(
                leading: const Icon(Icons.home),
                title: const Text("Home"),
                onTap: () {
                  Navigator.pop(context);
                },
              ),

              /// SHOP
              ExpansionTile(
                leading: const Icon(Icons.store),
                title: const Text("Shop"),
                children: [
                  _buildCategoryTile(context, "Cushions"),
                  _buildCategoryTile(context, "Apron"),
                  _buildCategoryTile(context, "Frame"),
                  _buildCategoryTile(context, "Bags"),
                  _buildCategoryTile(context, "Mug"),
                ],
              ),

              /// WEAR
              ExpansionTile(
                leading: const Icon(Icons.checkroom),
                title: const Text("Wear"),
                children: [
                  _buildCategoryTile(context, "Cap Print"),
                  _buildCategoryTile(context, "Cartoon Tshirt"),
                  _buildCategoryTile(context, "Developers Tshirt"),
                  _buildCategoryTile(context, "Girls Tshirt"),
                  _buildCategoryTile(context, "Boys Tshirt"),
                  _buildCategoryTile(context, "Bear Tshirt"),
                ],
              ),

              /// CUSTOMIZED
              ExpansionTile(
                leading: const Icon(Icons.brush),
                title: const Text("Customized"),
                children: [
                  _buildCategoryTile(context, "Customized Mug Print"),
                  _buildCategoryTile(context, "Customized Cushion Print 16*16"),
                  _buildCategoryTile(context, "Customized Cushion Print 12*12"),
                  _buildCategoryTile(context, "Customized Keychain Print"),
                  _buildCategoryTile(context, "Customized Tshirt Print"),
                ],
              ),

              /// PORTFOLIO
              ListTile(
                leading: const Icon(Icons.photo),
                title: const Text("Portfolio"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const PortfolioPage()),
                  );
                },
              ),

              /// ORDER STATUS
              ListTile(
                leading: const Icon(Icons.local_shipping),
                title: const Text("Order Status"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const OrderStatusPage()),
                  );
                },
              ),

              /// ORDER HISTORY
              ListTile(
                leading: const Icon(Icons.history),
                title: const Text("Order History"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const OrderHistoryPage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),

      // ---------------- BODY ---------------- //
      body: screens[currentIndex],

      // ---------------- BOTTOM NAV ---------------- //
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),

          const BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "Search",
          ),

          BottomNavigationBarItem(
            label: "Wishlist",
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
          ),

          const BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

ListTile _buildCategoryTile(BuildContext context, String category) {
  return ListTile(
    title: Text(category),
    onTap: () {
      final filteredProducts = productsData
          .where((product) => product["category"] == category)
          .toList();

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
              CategoryPage(categoryName: category, products: filteredProducts),
        ),
      );
    },
  );
}
