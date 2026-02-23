import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final supabase = Supabase.instance.client;

  Future<String> createCustomer({
    required String name,
    required String email,
    required String phone,
    required String address,
  }) async {
    final response = await supabase.from('customers').insert({
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
    }).select().single();

    return response['id'];
  }

  Future<String> createOrder({
    required String customerId,
    required double total,
    required String paymentMethod,
  }) async {
    final response = await supabase.from('orders').insert({
      'customer_id': customerId,
      'total_amount': total,
      'payment_method': paymentMethod,
      'payment_status': 'pending'
    }).select().single();

    return response['id'];
  }

  Future<void> insertOrderItems({
    required String orderId,
    required List items,
  }) async {
    for (var item in items) {
      await supabase.from('order_items').insert({
        'order_id': orderId,
        'product_name': item.name,
        'price': item.price,
        'quantity': item.quantity,
      });
    }
  }
}