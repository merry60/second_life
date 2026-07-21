import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../routes/app_routes.dart';
import '../themes/app_theme.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  bool _isLoading = false;
  String? _errorMessage;

  Future<void> _onContinue() async {
    final email = _emailController.text.trim();

    if (email.isEmpty) {
      setState(() => _errorMessage = 'Please enter your email address');
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // Send OTP to the user's email via Supabase
      await Supabase.instance.client.auth.resetPasswordForEmail(email);

      if (!mounted) return;

      // Navigate to check-email screen, passing the email as argument
      Navigator.of(context).pushReplacementNamed(
        AppRoutes.checkEmail,
        arguments: email,
      );
    } on AuthException catch (e) {
      setState(() => _errorMessage = e.message);
    } catch (e) {
      setState(() => _errorMessage = 'Something went wrong. Please try again.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldWarm,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Back button
              Padding(
                padding: const EdgeInsets.only(left: 12, top: 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.arrow_back,
                        color: AppColors.textSecondary, size: 24),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingXL),
                child: Column(
                  children: [
                    Text(
                      'Forget Password?',
                      style: AppTextStyles.heading1.copyWith(
                        fontFamily: 'serif',
                        fontSize: 26,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "No worries! Enter your email address and we'll send you a code to reset your password.",
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodyMuted.copyWith(height: 1.5),
                    ),
                    const SizedBox(height: 36),

                    // Envelope illustration
                    Image.asset(
                      'assets/images/image copy 7.png',
                      height: 120,
                    ),
                    const SizedBox(height: 36),

                    // Email field
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Email Address', style: AppTextStyles.label),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.surfaceLight,
                        borderRadius: BorderRadius.circular(AppSizes.radiusLG),
                        border:
                            Border.all(color: AppColors.borderLight, width: 1),
                      ),
                      child: TextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        style: const TextStyle(
                            fontSize: 15, color: AppColors.textSecondary),
                        decoration: const InputDecoration(
                          hintText: 'xyz@gmail.com',
                          hintStyle:
                              TextStyle(fontSize: 15, color: AppColors.textHint),
                          prefixIcon: Icon(Icons.mail_outline,
                              color: AppColors.textMuted, size: AppSizes.iconMD),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 16, vertical: 14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Error message
                    if (_errorMessage != null)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: AppColors.errorBackground,
                          borderRadius:
                              BorderRadius.circular(AppSizes.radiusMD),
                          border: Border.all(color: AppColors.errorBorder),
                        ),
                        child: Center(
                          child: Text(_errorMessage!,
                              style: AppTextStyles.bodyRegular
                                  .copyWith(color: AppColors.error)),
                        ),
                      ),
                    const SizedBox(height: 16),

                    // Continue button
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _onContinue,
                        child: _isLoading
                            ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: Colors.white,
                                ),
                              )
                            : const Text('Continue'),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Back to login
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context)
                            .pushReplacementNamed(AppRoutes.login);
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.arrow_back,
                              size: 16, color: AppColors.primary),
                          const SizedBox(width: 6),
                          Text('Back to login', style: AppTextStyles.linkText),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
