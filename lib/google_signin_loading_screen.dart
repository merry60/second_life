import 'package:flutter/material.dart';
import 'profile_setup_screen.dart';

class GoogleSignInLoadingScreen extends StatefulWidget {
  const GoogleSignInLoadingScreen({super.key});

  @override
  State<GoogleSignInLoadingScreen> createState() =>
      _GoogleSignInLoadingScreenState();
}

class _GoogleSignInLoadingScreenState extends State<GoogleSignInLoadingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _spinnerController;

  @override
  void initState() {
    super.initState();
    _spinnerController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();

    // Navigate to profile setup after loading
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const ProfileSetupScreen()),
        );
      }
    });
  }

  @override
  void dispose() {
    _spinnerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3EBE1),
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(flex: 2),

            // Logo
            Center(
              child: Image.asset(
                'assets/images/logo.png',
                width: 160,
              ),
            ),

            const SizedBox(height: 40),

            // Loading spinner
            RotationTransition(
              turns: _spinnerController,
              child: Image.asset(
                'assets/images/loading.png',
                width: 45,
                height: 45,
              ),
            ),
            const SizedBox(height: 24),

            // Signing in text
            const Text(
              'Signing in you...',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2D2D2D),
                fontFamily: 'serif',
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Please wait while we\nset things up.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF8A8A8A),
                height: 1.5,
              ),
            ),

            const Spacer(flex: 3),

            // Security badge at bottom
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 28.0, vertical: 30),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: const Color(0xFFF9F5F0),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE8E0D5)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFEDE5DA),
                      ),
                      child: const Icon(
                        Icons.verified_user_outlined,
                        color: Color(0xFFC9A96E),
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Securing your account',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2D2D2D),
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'We use secure authentication\nto keep your data safe.',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF8A8A8A),
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
