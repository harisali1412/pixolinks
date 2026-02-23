import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pixolinks/features/wishlist/wishlist_manager.dart';
import 'package:pixolinks/features/cart/cart_manager.dart';
import 'package:pixolinks/features/navigation/app_bar.dart';

class ProductDetailsPage extends StatefulWidget {
  final Map<String, String> product;

  const ProductDetailsPage({super.key, required this.product});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  int quantity = 1;
  String selectedColor = "Black";
  String selectedSize = "S";

  final List<String> colors = ["Black", "White", "Red", "Blue"];
  final List<String> sizes = ["S", "M", "L", "XL"];

  @override
  Widget build(BuildContext context) {
    final wishlist = Provider.of<WishlistManager>(context);
    final cart = Provider.of<CartManager>(context);

    return Scaffold(
      appBar: buildAppBarWithWishlist(context, widget.product["name"]!),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // PRODUCT IMAGE
            Image.asset(
              widget.product["image"]!,
              width: double.infinity,
              height: 300,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 20),

            // PRODUCT TITLE
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                widget.product["name"]!,
                style: const TextStyle(
                    fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),

            // PRICE
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(
                    "Rs. ${widget.product["price"]}",
                    style: TextStyle(
                        fontSize: 20,
                        color: Theme.of(context).primaryColor,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 12),
                  if (widget.product["oldPrice"] != null &&
                      widget.product["oldPrice"]!.isNotEmpty)
                    Text(
                      "Rs. ${widget.product["oldPrice"]}",
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // COLOR SELECTION
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Text(
                    "Color: ",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  ...colors.map((color) => GestureDetector(
                        onTap: () => setState(() => selectedColor = color),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: selectedColor == color
                                ? Theme.of(context).primaryColor
                                : Colors.grey[300],
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            color,
                            style: TextStyle(
                              color: selectedColor == color
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ))
                ],
              ),
            ),
            const SizedBox(height: 12),

            // SIZE SELECTION
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Text(
                    "Size: ",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  ...sizes.map((size) => GestureDetector(
                        onTap: () => setState(() => selectedSize = size),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: selectedSize == size
                                ? Theme.of(context).primaryColor
                                : Colors.grey[300],
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            size,
                            style: TextStyle(
                              color: selectedSize == size
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ))
                ],
              ),
            ),
            const SizedBox(height: 16),

            // QUANTITY SELECTOR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Text(
                    "Quantity: ",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  IconButton(
                    onPressed: () {
                      if (quantity > 1) setState(() => quantity--);
                    },
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                  Text(quantity.toString(),
                      style: const TextStyle(fontSize: 16)),
                  IconButton(
                    onPressed: () => setState(() => quantity++),
                    icon: const Icon(Icons.add_circle_outline),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // ADD TO CART BUTTON
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.shopping_cart),
                  label: const Text("Add to Cart"),
                  onPressed: () {
                    cart.addToCart({
                      "name": widget.product["name"]!,
                      "price": widget.product["price"]!,
                      "quantity": quantity,
                      "color": selectedColor,
                      "size": selectedSize,
                      "image": widget.product["image"]!,
                    });
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text(
                            "${widget.product["name"]} added to cart!")));
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ADD TO WISHLIST BUTTON
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: Icon(
                    wishlist.isInWishlist(widget.product)
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: Colors.white,
                  ),
                  label: Text(
                    wishlist.isInWishlist(widget.product)
                        ? "Remove from Wishlist"
                        : "Add to Wishlist",
                    style: const TextStyle(fontSize: 16),
                  ),
                  onPressed: () => wishlist.toggleWishlist(widget.product),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // DESCRIPTION
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Product Description",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).textTheme.bodyLarge?.color),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                widget.product["description"] ??
                    "No description available for this product.",
                style: const TextStyle(fontSize: 16, height: 1.5),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}





// import 'package:flutter/material.dart';
// import 'package:pixolinks/features/navigation/app_bar.dart';
// import 'package:provider/provider.dart';
// import 'package:pixolinks/features/wishlist/wishlist_manager.dart';

// class ProductDetailsPage extends StatelessWidget {
//   final Map<String, String> product;

//   const ProductDetailsPage({super.key, required this.product});

//   @override
//   Widget build(BuildContext context) {
//     final wishlist = Provider.of<WishlistManager>(context);

//     return Scaffold(
//       appBar: buildAppBarWithWishlist(context, product["name"]!),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// PRODUCT IMAGE
//             Image.asset(
//               product["image"]!,
//               width: double.infinity,
//               height: 300,
//               fit: BoxFit.contain,
//             ),
//             const SizedBox(height: 20),

//             /// PRODUCT TITLE
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: Text(
//                 product["name"]!,
//                 style: const TextStyle(
//                     fontSize: 24, fontWeight: FontWeight.bold),
//               ),
//             ),
//             const SizedBox(height: 12),

//             /// PRICE ROW
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: Row(
//                 children: [
//                   Text(
//                     "Rs. ${product["price"]}",
//                     style: TextStyle(
//                         fontSize: 20,
//                         color: Theme.of(context).primaryColor,
//                         fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(width: 12),
//                   if (product["oldPrice"] != null &&
//                       product["oldPrice"]!.isNotEmpty)
//                     Text(
//                       "Rs. ${product["oldPrice"]}",
//                       style: const TextStyle(
//                         fontSize: 16,
//                         color: Colors.grey,
//                         decoration: TextDecoration.lineThrough,
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 16),

//             /// ADD TO WISHLIST BUTTON
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton.icon(
//                   icon: Icon(
//                     wishlist.isInWishlist(product)
//                         ? Icons.favorite
//                         : Icons.favorite_border,
//                     color: Colors.white,
//                   ),
//                   label: Text(
//                     wishlist.isInWishlist(product)
//                         ? "Remove from Wishlist"
//                         : "Add to Wishlist",
//                     style: const TextStyle(fontSize: 16),
//                   ),
//                   onPressed: () => wishlist.toggleWishlist(product),
//                   style: ElevatedButton.styleFrom(
//                     padding: const EdgeInsets.symmetric(vertical: 14),
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),

//             /// DESCRIPTION SECTION
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: Text(
//                 "Product Description",
//                 style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: Theme.of(context).textTheme.bodyLarge?.color),
//               ),
//             ),
//             const SizedBox(height: 8),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: Text(
//                 product["description"] ??
//                     "No description available for this product.",
//                 style: const TextStyle(fontSize: 16, height: 1.5),
//               ),
//             ),
//             const SizedBox(height: 20),

//             /// ADDITIONAL INFO (optional like website: category, material)
//             if (product["category"] != null)
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 child: Row(
//                   children: [
//                     const Text(
//                       "Category: ",
//                       style: TextStyle(
//                           fontWeight: FontWeight.bold, fontSize: 16),
//                     ),
//                     Text(
//                       product["category"]!,
//                       style: const TextStyle(fontSize: 16),
//                     ),
//                   ],
//                 ),
//               ),
//             if (product["material"] != null)
//               Padding(
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                 child: Row(
//                   children: [
//                     const Text(
//                       "Material: ",
//                       style: TextStyle(
//                           fontWeight: FontWeight.bold, fontSize: 16),
//                     ),
//                     Text(
//                       product["material"]!,
//                       style: const TextStyle(fontSize: 16),
//                     ),
//                   ],
//                 ),
//               ),

//             const SizedBox(height: 30),
//           ],
//         ),
//       ),
//     );
//   }
// }
