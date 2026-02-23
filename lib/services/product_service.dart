import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/product_model.dart';

class ProductService {
  final supabase = Supabase.instance.client;

  Future<List<Product>> fetchProducts() async {
    final response = await supabase
        .from('products')
        .select()
        .eq('is_active', true);

    return (response as List)
        .map((product) => Product.fromJson(product))
        .toList();
  }
}