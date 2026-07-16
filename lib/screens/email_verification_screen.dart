import 'package:flutter/material.dart';
import 'package:second_life/auth/auth_services.dart';
import '../routes/app_routes.dart';
import '../themes/app_theme.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final _codeController = TextEditingController();
  final AuthService _authService = AuthService();

  bool _isLoading = false;
  String _email = '';
  String _name = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Extract the email and name passed from SignUpScreen
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (args != null) {
      _email = args['email'] ?? '';
      _name = args['name'] ?? '';
    }
  }

  Future<void> _onVerify() async {
    final code = _codeController.text.trim();

    if (code.length < 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter the full 8-digit code')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Send the code to Supabase
      await _authService.verifyOTP(email: _email, code: code);

      // On Success: Navigate to Profile Setup, passing the name along!
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Email verified successfully!')),
        );
        Navigator.of(context).pushReplacementNamed(
          AppRoutes.profileSetup,
          arguments: {'name': _name},
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString().replaceAll('Exception: ', '')),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldWarm,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () =>
              Navigator.of(context).pushReplacementNamed(AppRoutes.signup),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingXL),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              // Title
              Text(
                'Verify your email',
                style: AppTextStyles.heading1.copyWith(fontFamily: 'serif'),
              ),
              const SizedBox(height: AppSizes.paddingSM),

              // Dynamic subtitle showing their email
              Text(
                'We sent a 8-digit code to\n$_email',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMuted,
              ),
              const SizedBox(height: AppSizes.paddingXXL),

              // OTP Input Field
              Align(
                alignment: Alignment.centerLeft,
                child: Text('Verification Code', style: AppTextStyles.label),
              ),
              const SizedBox(height: AppSizes.paddingSM),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.surfaceLight,
                  borderRadius: BorderRadius.circular(AppSizes.radiusLG),
                  border: Border.all(color: AppColors.borderLight, width: 1),
                ),
                child: TextField(
                  controller: _codeController,
                  keyboardType: TextInputType.number,
                  maxLength: 8, // Limit to 6 digits
                  textAlign: TextAlign.center, // Center the text
                  style: const TextStyle(
                    fontSize: 24,
                    letterSpacing: 8,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                  decoration: const InputDecoration(
                    hintText: '00000000',
                    counterText: "", // Hides the character counter below
                    hintStyle: TextStyle(
                      fontSize: 24,
                      letterSpacing: 8,
                      color: AppColors.textHint,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
              const SizedBox(height: AppSizes.paddingXL),

              // Verify Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _onVerify,
                  child: _isLoading
                      ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text('Verify Code'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
