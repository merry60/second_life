import 'package:flutter/material.dart';
import '../routes/app_routes.dart';
import '../themes/app_theme.dart';

class CheckEmailScreen extends StatelessWidget {
  const CheckEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldWarm,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(flex: 2),

              // Paper airplane illustration
              SizedBox(
                width: 140,
                height: 140,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Sparkles (using simple icons/containers)
                    Positioned(
                      top: 10,
                      right: 15,
                      child: Icon(Icons.star_border_rounded,
                          color: const Color(0xFFC9A96E).withOpacity(0.5),
                          size: 20),
                    ),
                    Positioned(
                      bottom: 40,
                      left: 10,
                      child: Icon(Icons.star_border_rounded,
                          color: const Color(0xFFC9A96E).withOpacity(0.5),
                          size: 16),
                    ),
                    
                    // Main circle with airplane
                    Container(
                      width: 100,
                      height: 100,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFEDE5DA),
                      ),
                      child: const Icon(
                        Icons.send_rounded,
                        size: 50,
                        color: Color(0xFFC9A96E),
                      ),
                    ),

                    // Checkmark badge
                    Positioned(
                      bottom: 15,
                      right: 15,
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A1A1A),
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: const Color(0xFFF3EBE1), width: 3),
                        ),
                        child: const Icon(
                          Icons.check,
                          size: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // Title
              const Text(
                'Check your email',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1A1A),
                  fontFamily: 'serif',
                ),
              ),
              const SizedBox(height: 16),

              // Subtitle
              const Text(
                'If this email is registered,\nyou will recieve a reset link\nshortly.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xFF2D2D2D),
                  height: 1.5,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const Spacer(flex: 3),

              // Back to login button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.of(context).pushNamedAndRemoveUntil(
                      AppRoutes.login,
                      (route) => false,
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFFE8E0D5), width: 1.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Back to login',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFC9A96E),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Security info box
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFEBE3D9),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: const Color(0xFFC9A96E), width: 1.5),
                      ),
                      child: const Icon(
                        Icons.verified_user_outlined,
                        color: Color(0xFFC9A96E),
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Text(
                        "For security reason,we don't confirm\nwhether an account exist with this email.",
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF2D2D2D),
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
