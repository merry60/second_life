import 'package:flutter/material.dart';
import '../routes/app_routes.dart';
import '../themes/app_theme.dart';

/// Confirmation screen shown after the user requests a password reset.
/// Receives the email as a route argument and provides navigation
/// to either the OTP screen or back to login.
class CheckEmailScreen extends StatelessWidget {
  const CheckEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Retrieve the email passed from ForgotPasswordScreen
    final email = ModalRoute.of(context)?.settings.arguments as String? ?? '';

    return Scaffold(
      backgroundColor: AppColors.scaffoldWarm,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingXL),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(flex: 2),

              // Send icon illustration
              SizedBox(
                width: 140,
                height: 140,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned(
                      top: 10,
                      right: 15,
                      child: Icon(Icons.star_border_rounded,
                          color: AppColors.primary.withValues(alpha: 0.5),
                          size: 20),
                    ),
                    Positioned(
                      bottom: 40,
                      left: 10,
                      child: Icon(Icons.star_border_rounded,
                          color: AppColors.primary.withValues(alpha: 0.5),
                          size: 16),
                    ),
                    Container(
                      width: 100,
                      height: 100,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.highlightBeige,
                      ),
                      child: const Icon(
                        Icons.send_rounded,
                        size: 50,
                        color: AppColors.primary,
                      ),
                    ),
                    Positioned(
                      bottom: 15,
                      right: 15,
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: AppColors.textPrimary,
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: AppColors.scaffoldWarm, width: 3),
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
              Text(
                'Check your email',
                style: AppTextStyles.heading1.copyWith(fontFamily: 'serif'),
              ),
              const SizedBox(height: 16),

              // Subtitle
              Text(
                'We have sent a 6-digit verification\ncode to your email address.',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyLarge.copyWith(height: 1.5),
              ),
              if (email.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  email,
                  style: AppTextStyles.label.copyWith(color: AppColors.primary),
                ),
              ],

              const Spacer(flex: 3),

              // Enter Code button → go to OTP screen
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pushReplacementNamed(
                      AppRoutes.verifyOtp,
                      arguments: email,
                    );
                  },
                  child: const Text('Enter Code'),
                ),
              ),
              const SizedBox(height: 12),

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
                  child: const Text('Back to login'),
                ),
              ),
              const SizedBox(height: 20),

              // Security info box
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  color: AppColors.highlightWarm,
                  borderRadius: BorderRadius.circular(AppSizes.radiusLG),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border:
                            Border.all(color: AppColors.primary, width: 1.5),
                      ),
                      child: const Icon(
                        Icons.verified_user_outlined,
                        color: AppColors.primary,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        "For security reasons, we don't confirm\nwhether an account exists with this email.",
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.textSecondary,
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
