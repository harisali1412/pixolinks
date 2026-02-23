import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      color: isDark ? Colors.black : Colors.white,
      padding: const EdgeInsets.all(16),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 600;

          Widget content = isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _companyColumn(isDark),
                    const SizedBox(height: 16),
                    _quickLinksColumn(),
                    const SizedBox(height: 16),
                    _newsletterColumn(),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _companyColumn(isDark)),
                    Expanded(child: _quickLinksColumn()),
                    Expanded(child: _newsletterColumn()),
                  ],
                );

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                content,
                const SizedBox(height: 24),
                const Divider(),
                const SizedBox(height: 8),
                _footerBottom(isDark),
              ],
            ),
          );
        },
      ),
    );
  }

  // ---------------- Helper Columns ---------------- //

  Widget _companyColumn(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(
          isDark
              ? "assets/logo/lightpixolinks.png"
              : "assets/logo/darkpixolinks.png",
          height: 50,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 8),
        const Text(
          "Our goal is to Promote & Sell Quality Cushion Prints, "
          "T-Shirt Prints, Customized Mugs & Digital Products "
          "At Very Reasonable Prices.",
          style: TextStyle(fontSize: 13),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _socialIcon(
              icon: FontAwesomeIcons.facebookF,
              color: Colors.blue,
              url: "https://www.facebook.com/pixolinks/",
            ),
            const SizedBox(width: 8),
            _socialIcon(
              icon: FontAwesomeIcons.instagram,
              color: Color(0xFFC13584),
              url: "https://www.instagram.com/pixolinks/",
            ),
            const SizedBox(width: 8),
            _socialIcon(
              icon: FontAwesomeIcons.whatsapp,
              color: Colors.green,
              url: "https://wa.me/923077614226",
            ),
          ],
        ),
      ],
    );
  }

  Widget _quickLinksColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text("Shop", style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        Text("Exchange/Refund"),
        SizedBox(height: 16),
        Text("Customer Services", style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        Text("Terms & Conditions"),
      ],
    );
  }

  Widget _newsletterColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Stay in touch…", style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text(
          "Subscribe and be the first to know about exclusive offers, products, promotions & more.",
          style: TextStyle(fontSize: 13),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TextFormField(
                decoration: InputDecoration(
                  hintText: "Enter your email...",
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.cyan,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text("Submit", style: TextStyle(color: Colors.white),),
            )
          ],
        ),
      ],
    );
  }

  // ---------------- Footer Bottom ---------------- //

  Widget _footerBottom(bool isDark) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Expanded(
          child: Text(
            "© 2021 - Present Pixolinks. All Rights Reserved.",
            style: TextStyle(fontSize: 11),
          ),
        ),
        Row(
          children: [
            _paymentIcon("assets/icons/amex.png"),
            const SizedBox(width: 4),
            _paymentIcon("assets/icons/applepay.png", isDark: isDark),
            const SizedBox(width: 4),
            _paymentIcon("assets/icons/gpay.png", isDark: isDark),
            const SizedBox(width: 4),
            _paymentIcon("assets/icons/mastercard.png", isDark: isDark),
            const SizedBox(width: 4),
            _paymentIcon("assets/icons/opay.png", isDark: isDark),
          ],
        )
      ],
    );
  }

  // ---------------- Helpers ---------------- //

  Widget _socialIcon(
      {required IconData icon, required Color color, required String url}) {
    return InkWell(
      onTap: () => launchUrl(Uri.parse(url)),
      child: CircleAvatar(
        radius: 16,
        backgroundColor: color,
        child: Icon(icon, size: 18, color: Colors.white),
      ),
    );
  }

  Widget _paymentIcon(String asset, {bool isDark = false}) {
    // Only invert ApplePay logo for dark mode if needed
    final invert = isDark && asset.contains("applepay");
    return ColorFiltered(
      colorFilter: invert
          ? const ColorFilter.mode(Colors.white, BlendMode.srcIn)
          : const ColorFilter.mode(Colors.transparent, BlendMode.multiply),
      child: Image.asset(
        asset,
        height: 20,
        fit: BoxFit.contain,
      ),
    );
  }
}
