import 'dart:convert';
import 'package:http/http.dart' as http;

class GoogleReviewsService {
  final String apiKey = "AIzaSyAhFU0LX3iwGgpIDQIeoDvOqAVMVtkswUY";
  final String placeId = "ChIJRSWHvXsBGTkRZqoCZ8FQsbQ";

  // Fetch reviews
  Future<Map<String, dynamic>> fetchReviews() async {
    final url = Uri.parse(
      "https://maps.googleapis.com/maps/api/place/details/json"
      "?place_id=$placeId"
      "&fields=name,rating,user_ratings_total,reviews"
      "&key=$apiKey",
    );

    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      // Extract rating, total, and reviews
      return {
        "rating": data["result"]["rating"] ?? 0.0,
        "user_ratings_total": data["result"]["user_ratings_total"] ?? 0,
        "reviews": data["result"]["reviews"] ?? [],
      };
    } else {
      throw Exception("Failed to load Google reviews");
    }
  }
}
