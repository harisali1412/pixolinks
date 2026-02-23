import 'package:flutter/material.dart';
import 'package:pixolinks/features/products/products_data.dart';
import 'package:pixolinks/features/products/product_card.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String searchQuery = "";
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final filteredProducts = productsData.where((product) {
      final name = product["name"]!.toLowerCase();
      final category = product["category"]!.toLowerCase();
      final query = searchQuery.toLowerCase();

      return name.contains(query) || category.contains(query);
    }).toList();

    return Column(
      children: [

        /// SEARCH FIELD
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: _controller,
            decoration: InputDecoration(
              hintText: "Search products...",
              prefixIcon: const Icon(Icons.search),
              suffixIcon: searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _controller.clear();
                        setState(() => searchQuery = "");
                      },
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onChanged: (value) {
              setState(() {
                searchQuery = value;
              });
            },
          ),
        ),

        /// RESULTS
        Expanded(
          child: filteredProducts.isEmpty
              ? const Center(
                  child: Text(
                    "No products found",
                    style: TextStyle(fontSize: 16),
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: filteredProducts.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.65,
                  ),
                  itemBuilder: (context, index) {
                    return ProductCard(
                      product: filteredProducts[index],
                    );
                  },
                ),
        ),
      ],
    );
  }
}
