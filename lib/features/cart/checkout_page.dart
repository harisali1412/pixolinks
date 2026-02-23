import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pixolinks/features/cart/cart_manager.dart';
import 'package:pixolinks/features/cart/order_success_page.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();

  String paymentMethod = "COD";

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartManager>(context);

    const double deliveryCharges = 200;

    double grandTotal = cart.totalPrice + deliveryCharges;

    return Scaffold(
      appBar: AppBar(title: const Text("Checkout")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// ORDER SUMMARY
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Theme.of(context).cardColor,
              ),
              child: Column(
                children: [
                  const Text(
                    "Order Summary",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  ...cart.cartItems.map(
                    (item) => Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("${item["name"]} x${item["quantity"]}"),
                        Text(
                          "Rs. ${(item["quantity"] * double.parse(item["price"])).toStringAsFixed(0)}",
                        ),
                      ],
                    ),
                  ),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [Text("Delivery"), Text("Rs. 200")],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Total",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "Rs. ${grandTotal.toStringAsFixed(0)}",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// CUSTOMER FORM
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: "Full Name"),
                    validator: (value) =>
                        value!.isEmpty ? "Enter your name" : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: phoneController,
                    decoration: const InputDecoration(
                      labelText: "Phone Number",
                    ),
                    keyboardType: TextInputType.phone,
                    validator: (value) =>
                        value!.isEmpty ? "Enter phone number" : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: addressController,
                    decoration: const InputDecoration(labelText: "Address"),
                    maxLines: 2,
                    validator: (value) =>
                        value!.isEmpty ? "Enter address" : null,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// PAYMENT METHOD
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Payment Method",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                RadioListTile(
                  title: const Text("Cash on Delivery"),
                  value: "COD",
                  groupValue: paymentMethod,
                  onChanged: (value) {
                    setState(() {
                      paymentMethod = value.toString();
                    });
                  },
                ),
                RadioListTile(
                  title: const Text("Bank Transfer"),
                  value: "BANK",
                  groupValue: paymentMethod,
                  onChanged: (value) {
                    setState(() {
                      paymentMethod = value.toString();
                    });
                  },
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// PLACE ORDER BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final supabase = Supabase.instance.client;

                    try {
                      /// Insert Customer
                      final customerResponse = await supabase
                          .from('customers')
                          .insert({
                            'name': nameController.text,
                            'email': "guest@email.com",
                            'phone': phoneController.text,
                            'address': addressController.text,
                          })
                          .select()
                          .single();

                      final customerId = customerResponse['id'];

                      /// Create Order
                      final orderResponse = await supabase
                          .from('orders')
                          .insert({
                            'customer_id': customerId,
                            'total_amount': grandTotal,
                            'payment_method': paymentMethod,
                            'payment_status': paymentMethod == "STRIPE"
                                ? 'pending'
                                : 'pending',
                          })
                          .select()
                          .single();

                      final orderId = orderResponse['id'];

                      /// Insert Order Items
                      for (var item in cart.cartItems) {
                        await supabase.from('order_items').insert({
                          'order_id': orderId,
                          'product_name': item["name"],
                          'price': double.parse(item["price"]),
                          'quantity': item["quantity"],
                        });
                      }

                      /// If Stripe Selected
                      if (paymentMethod == "STRIPE") {
                        await makeStripePayment(grandTotal);

                        /// Update payment status after success
                        await supabase
                            .from('orders')
                            .update({'payment_status': 'paid'})
                            .eq('id', orderId);
                      }

                      cart.clearCart();

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const OrderSuccessPage(),
                        ),
                      );
                    } catch (e) {
                      print("Checkout Error: $e");
                    }
                  }
                },

                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text("Place Order"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> makeStripePayment(double amount) async {
    try {
      final supabase = Supabase.instance.client;

      /// Call Edge Function
      final response = await supabase.functions.invoke(
        'create-payment-intent',
        body: {
          'amount': (amount * 100).toInt(), // Stripe uses cents
        },
      );

      final clientSecret = response.data['clientSecret'];

      /// Initialize Payment Sheet
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          merchantDisplayName: "Pixolinks",
          paymentIntentClientSecret: clientSecret,
          style: ThemeMode.light,
        ),
      );

      /// Present Payment Sheet
      await Stripe.instance.presentPaymentSheet();
    } catch (e) {
      print("Stripe Error: $e");
      rethrow;
    }
  }
}
