import 'package:flutter/material.dart';
import 'package:pixolinks/features/cart/cart_manager.dart';
import 'package:provider/provider.dart';
import 'package:pixolinks/features/navigation/main_navigation.dart';
import 'package:pixolinks/features/wishlist/wishlist_manager.dart';
import 'package:pixolinks/splash_screen.dart';
import 'package:pixolinks/themes/app_theme.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Stripe.publishableKey = "pk_test_51T1neqAnEC1zagsPUOulKYO6tvLXcec5JtCTqEGzTXnIwKcDr9fJoNxDDIlTjnTn5bnW6yOzsGp8diTLhgEM01zX009tuTsSwU";

  await Supabase.initialize(
    url: 'https://obkvztdzxkwkoqtvtoyp.supabase.co',
    anonKey: 'sb_publishable_j2vMyl_h08wuuZR86OIk8A_r9QLiGuP',
  );

  runApp(const MyApp());
}

// Supabase public key 
// sb_publishable_j2vMyl_h08wuuZR86OIk8A_r9QLiGuP

// Supabase  project/api url
// https://obkvztdzxkwkoqtvtoyp.supabase.co

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => WishlistManager()),
        ChangeNotifierProvider(create: (_) => CartManager()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Pixolinks',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        initialRoute: '/',
        routes: {
          '/': (context) => const SplashScreen(),
          '/home': (context) => const MainNavigation(),
        },
      ),
    );
  }
}
