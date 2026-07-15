import 'package:flutter/material.dart';
import '../routes/app_routes.dart';
import '../themes/app_theme.dart';

class WelcomeBackScreen extends StatefulWidget {
  const WelcomeBackScreen({super.key});

  @override
  State<WelcomeBackScreen> createState() => _WelcomeBackScreenState();
}

class _WelcomeBackScreenState extends State<WelcomeBackScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(context).pushReplacementNamed(AppRoutes.buyerHome);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3EBE1),
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(flex: 3),

            // Logo
            Center(
              child: Image.asset(
                'assets/images/logo.png',
                width: 180,
              ),
            ),

            const Spacer(flex: 2),

            // Loading spinner
            RotationTransition(
              turns: _controller,
              child: Image.asset(
                'assets/images/loading.png',
                width: 45,
                height: 45,
              ),
            ),
            const SizedBox(height: 20),

            // Welcome text
            RichText(
              text: const TextSpan(
                style: TextStyle(fontSize: 18, fontFamily: 'serif'),
                children: [
                  TextSpan(
                    text: 'Welcome back , ',
                    style: TextStyle(
                      color: Color(0xFF2D2D2D),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextSpan(
                    text: 'User',
                    style: TextStyle(
                      color: Color(0xFFC9A96E),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Loading your favorites...',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF8A8A8A),
              ),
            ),

            const Spacer(flex: 3),
          ],
        ),
      ),
    );
  }
}
