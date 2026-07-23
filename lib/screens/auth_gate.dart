import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:second_life/screens/splash_screen.dart';
import '../providers/auth_provider.dart';

import 'login_screen.dart';
import 'welcome_back_screen.dart';

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);

    return authState.when(
      data: (data) {
        // Agar session null hai matlab user logged out hai
        if (data.session == null) {
          return const LoginScreen();
        }

        // Agar session active hai, toh seedha Welcome/Home screen par le jao
        return const WelcomeBackScreen();
      },
      loading: () => const SplashScreen(),
      error: (error, stack) =>
          Scaffold(body: Center(child: Text('Error: $error'))),
    );
  }
}
