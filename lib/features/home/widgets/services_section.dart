import 'package:flutter/material.dart';
import 'package:pixolinks/features/products/products_data.dart';
import 'package:pixolinks/features/products/category_page.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final services = [
      {
        "title": "Custom T-Shirts",
        "image": "assets/images/tshirt.jpg",
        "category": "Custom Tshirts"
      },
      {
        "title": "Hoodies & Wear",
        "image": "assets/images/hoodie.png",
        "category": "Hoodies"
      },
      {
        "title": "Mugs Printing",
        "image": "assets/images/mug.png",
        "category": "Mug"
      },
      {
        "title": "Cushion Prints",
        "image": "assets/images/cushion.png",
        "category": "Cushions"
      },
      {
        "title": "Corporate Gifts",
        "image": "assets/images/gifts.jpeg",
        "category": "Gifts"
      },
      {
        "title": "Branding Design",
        "image": "assets/images/branding.png",
        "category": "Branding"
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "Our Services",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: services.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 0.85,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, index) {
              final service = services[index];

              return GestureDetector(
                onTap: () {
                  // Filter products by category
                  final filteredProducts = productsData
                      .where((product) =>
                          product["category"] == service["category"])
                      .toList();

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CategoryPage(
                        categoryName: service["category"]!,
                        products: filteredProducts,
                      ),
                    ),
                  );
                },
                child: Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 8),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          service["image"]!,
                          height: 50,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          service["title"]!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
