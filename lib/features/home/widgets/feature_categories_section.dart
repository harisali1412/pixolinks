import 'package:flutter/material.dart';
import 'package:pixolinks/features/products/category_page.dart';
import 'package:pixolinks/features/products/products_data.dart';

class FeaturedCategoriesSection extends StatelessWidget {
  const FeaturedCategoriesSection({super.key});

  final List<Map<String, String>> categories = const [
    {"name": "Cushions", "image": "assets/images/cushion.png"},
    {"name": "Apron", "image": "assets/images/apron.png"},
    {"name": "Frame", "image": "assets/images/frame1.png"},
    {"name": "Bags", "image": "assets/images/bag1.png"},
    {"name": "Mug", "image": "assets/images/mug.png"},
    {"name": "Cap Print", "image": "assets/images/cap1.jpg"},
    {"name": "Cartoon Tshirt", "image": "assets/images/doremon-tshirt-printing.png"},
    {"name": "Developers Tshirt", "image": "assets/images/google-tshirt.png"},
    {"name": "Girls Tshirt", "image": "assets/images/Anime-DragonGirl-Tshirt.png"},
    {"name": "Boys Tshirt", "image": "assets/images/Dragonball-Tshirt.png"},
    {"name": "Bear Tshirt", "image": "assets/images/pool-catoon-character.png"},
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Center(
            child: Text(
              "Featured Categories",
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),

        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: categories.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            return _categoryCard(context, categories[index]);
          },
        ),

        const SizedBox(height: 20),
      ],
    );
  }

  Widget _categoryCard(BuildContext context, Map<String, String> category) {
    final theme = Theme.of(context);

    final categoryProducts = productsData
        .where((product) => product["category"] == category["name"])
        .toList();

    return GestureDetector(
      onTap: () {
        if (categoryProducts.isNotEmpty) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CategoryPage(
                categoryName: category["name"]!,
                products: categoryProducts,
              ),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("No products available in ${category['name']}"),
            ),
          );
        }
      },
      child: Container(
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            if (theme.brightness == Brightness.light)
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                category["image"]!,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              category["name"]!,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            Icon(
              Icons.arrow_forward_ios,
              size: 18,
              color: theme.iconTheme.color?.withOpacity(0.6),
            ),
          ],
        ),
      ),
    );
  }
}
