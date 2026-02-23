import 'package:flutter/material.dart';
import 'package:pixolinks/services/google_reviews_service.dart';

class ReviewsSection extends StatelessWidget {
  const ReviewsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final googleService = GoogleReviewsService();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: FutureBuilder<Map<String, dynamic>>(
        future: googleService.fetchReviews(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Text("Failed to load reviews");
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Text("No reviews available");
          }

          final data = snapshot.data!;
          final reviews = data["reviews"] ?? [];
          final rating = data["rating"] ?? 0.0;
          final total = data["user_ratings_total"] ?? 0;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Google Reviews",
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                "⭐ $rating ($total reviews)",
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 16),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: reviews.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final review = reviews[index];
                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(
                            review["profile_photo_url"] ?? ""),
                      ),
                      title: Text(
                        review["author_name"] ?? "",
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        review["text"] ?? "",
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: Text(
                        "⭐ ${review["rating"] ?? 0}",
                        style: const TextStyle(color: Colors.amber),
                      ),
                    ),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
