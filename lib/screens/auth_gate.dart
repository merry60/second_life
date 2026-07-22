import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:second_life/screens/splash_screen.dart';
import '../providers/auth_provider.dart'; // Apna path check kar lein

// Yahan apni screens import karein
import 'login_screen.dart';
import 'welcome_back_screen.dart'; // Ya jo bhi aapki home/feed screen hai

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Ye StreamProvider background mein login/logout events detect karega
    final authState = ref.watch(authStateProvider);

    return authState.when(
      data: (data) {
        // Agar user logged in nahi hai, toh Login Screen dikhao
        if (data.session == null) {
          return const LoginScreen();
        }
        // Agar logged in hai, toh seedha Main App (Welcome/Feed) par le jao
        return const WelcomeBackScreen();
      },
      loading: () => const SplashScreen(),
      error: (error, stack) =>
          Scaffold(body: Center(child: Text('Error: $error'))),
    );
  }
}
