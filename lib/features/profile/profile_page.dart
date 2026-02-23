import 'package:flutter/material.dart';
import 'package:pixolinks/features/contact/contact_page.dart';
import 'package:pixolinks/features/orders/order_history_page.dart';
import 'package:pixolinks/features/wishlist/wishlist_page.dart';
import 'package:pixolinks/features/cart/cart_page.dart';
import 'package:pixolinks/features/orders/order_status_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Account Information"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            /// ---------------- PROFILE CARD ----------------
            Container(
              color: Theme.of(context).primaryColor.withOpacity(0.1),
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage("assets/profile/user.png"),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "John Doe",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          "john@example.com",
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          "+92 300 1234567",
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () {
                            // Navigate to edit profile
                          },
                          child: const Text("Edit Profile"),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// ---------------- QUICK ACCESS CARDS ----------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _quickAccessCard(
                    context,
                    icon: Icons.shopping_cart,
                    label: "Cart",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CartPage()),
                      );
                    },
                  ),
                  _quickAccessCard(
                    context,
                    icon: Icons.favorite,
                    label: "Wishlist",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const WishlistPage()),
                      );
                    },
                  ),
                  _quickAccessCard(
                    context,
                    icon: Icons.history,
                    label: "Orders",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const OrderHistoryPage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// ---------------- PROFILE OPTIONS ----------------
            _profileOption(
              context,
              icon: Icons.track_changes,
              label: "Order Status",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const OrderStatusPage()),
                );
              },
            ),
            _profileOption(
              context,
              icon: Icons.location_on,
              label: "Manage Addresses",
              onTap: () {
                // Navigate to Address Management Page
              },
            ),
            _profileOption(
              context,
              icon: Icons.payment,
              label: "Payment Methods",
              onTap: () {
                // Navigate to Payment Methods Page
              },
            ),
            _profileOption(
              context,
              icon: Icons.notifications,
              label: "Notifications",
              onTap: () {
                // Navigate to Notifications Settings
              },
            ),

            _profileOption(
              context,
              icon: Icons.contact_mail,
              label: "Contact Us",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ContactPage()),
                );
              },
            ),

            const SizedBox(height: 20),

            /// ---------------- LOGOUT ----------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  minimumSize: const Size.fromHeight(50),
                ),
                icon: const Icon(Icons.logout),
                label: const Text("Logout"),
                onPressed: () {
                  // TODO: Implement logout functionality
                },
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  /// ---------------- QUICK ACCESS CARD ----------------
  Widget _quickAccessCard(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: (MediaQuery.of(context).size.width - 64) / 3,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, size: 28, color: Theme.of(context).primaryColor),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  /// ---------------- PROFILE OPTION ----------------
  Widget _profileOption(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).primaryColor),
      title: Text(label, style: const TextStyle(fontSize: 16)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
