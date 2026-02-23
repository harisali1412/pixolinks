import 'package:flutter/material.dart';
import 'package:pixolinks/features/contact/contact_section.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key, this.title = "Contact Us"});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ContactSection(),
        ),
      ),
    );
  }
}
