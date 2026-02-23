import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pixolinks/features/products/product_card.dart';
import 'package:pixolinks/features/wishlist/wishlist_manager.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlist = Provider.of<WishlistManager>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Save Items")),
      body: wishlist.wishlistItems.isEmpty
          ? const Center(child: Text("Your wishlist is empty!"))
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: GridView.builder(
                itemCount: wishlist.wishlistItems.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.68,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemBuilder: (context, index) {
                  return ProductCard(product: wishlist.wishlistItems[index]);
                },
              ),
            ),
    );
  }
}
