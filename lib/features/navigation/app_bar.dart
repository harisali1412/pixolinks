import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pixolinks/features/wishlist/wishlist_manager.dart';
import 'package:pixolinks/features/wishlist/wishlist_page.dart';

PreferredSizeWidget buildAppBarWithWishlist(BuildContext context, String title) {
  final wishlist = Provider.of<WishlistManager>(context);

  return AppBar(
    title: Text(title),
    actions: [
      Stack(
        children: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.red),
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
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '${wishlist.wishlistItems.length}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
              ),
            ),
        ],
      ),
    ],
  );
}
