import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:second_life/buyer/buyer_search_results_screen.dart';

import 'splash_screen.dart';
import 'onboarding_screen.dart';
import 'login_screen.dart';
import 'signup_screen.dart';
import 'profile_setup_screen.dart';
import 'welcome_back_screen.dart';
import 'buyer_home_screen.dart';
import 'seller_inventory_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Second Life',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        textTheme: GoogleFonts.dmSansTextTheme(),
        scaffoldBackgroundColor: const Color(0xFFF9F9F9),
      ),
      home: const BuyerSearchResultsScreen(),
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/profile_setup': (context) => const ProfileSetupScreen(),
        '/welcome_back': (context) => const WelcomeBackScreen(),
        '/buyer_home': (context) => const BuyerHomeScreen(),
        '/seller_inventory': (context) => const SellerInventoryScreen(),
      },
    );
  }
}
