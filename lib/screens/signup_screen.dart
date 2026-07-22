import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:second_life/auth/auth_services.dart';
import '../routes/app_routes.dart';
import '../themes/app_theme.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // Initialize the auth service and a loading state
  final AuthService _authService = AuthService();
  bool _isLoading = false;

  bool _obscurePassword = true;
  String? _emailError;
  String? _errorMessage;
  int _passwordStrength = 0; // 0-4

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(_evaluatePasswordStrength);
  }

  void _evaluatePasswordStrength() {
    final password = _passwordController.text;
    int strength = 0;
    if (password.length >= 6) strength++;
    if (password.contains(RegExp(r'[A-Z]'))) strength++;
    if (password.contains(RegExp(r'[0-9]'))) strength++;
    if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) strength++;
    setState(() {
      _passwordStrength = strength;
    });
  }

  String _strengthLabel() {
    switch (_passwordStrength) {
      case 0:
        return '';
      case 1:
        return 'Weak (1/4)';
      case 2:
        return 'Weak (2/4)';
      case 3:
        return 'Medium (3/4)';
      case 4:
        return 'Strong (4/4)';
      default:
        return '';
    }
  }

  Color _strengthColor() {
    switch (_passwordStrength) {
      case 1:
        return AppColors.error;
      case 2:
        return AppColors.error;
      case 3:
        return AppColors.primary;
      case 4:
        return AppColors.success;
      default:
        return Colors.transparent;
    }
  }

  // --- UPDATED SIGN UP LOGIC ---
  // --- STRICT SIGN UP LOGIC ---
  Future<void> _onSignUp() async {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    // 1. Hard Stop: Check for empty fields
    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in all fields before continuing.'),
          backgroundColor: AppColors.error,
        ),
      );
      return; // THIS STOPS THE NAVIGATION
    }

    // 2. Start Loading
    setState(() {
      _isLoading = true;
    });

    try {
      // 3. Talk to Supabase
      await _authService.signUpWithEmail(
        email: email,
        password: password,
        name: name,
      );

      // 4. Success Navigation
      // 4. Success Navigation (Routing to Verification)
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Code sent to your email!')),
        );

        // Pass both email and name to the next screen!
        Navigator.of(context).pushReplacementNamed(
          AppRoutes
              .emailVerification, // Make sure to add this to your app_routes.dart
          arguments: {'email': email, 'name': name},
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            duration: const Duration(seconds: 5),
            content: Text(e.toString()),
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
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldWarm,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingXL),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 24),

              // Logo
              Center(child: Image.asset('assets/images/logo.png', width: 130)),
              const SizedBox(height: AppSizes.paddingXL),

              // Title
              Text(
                'Create your account',
                style: AppTextStyles.heading1.copyWith(fontFamily: 'serif'),
              ),
              const SizedBox(height: AppSizes.paddingSM),
              Text(
                'Join our community of fashion lovers',
                style: AppTextStyles.bodyMuted,
              ),
              const SizedBox(height: AppSizes.paddingXXL),

              // Full Name field
              _buildLabel('Full Name'),
              const SizedBox(height: AppSizes.paddingSM),
              _buildTextField(
                controller: _nameController,
                hintText: 'e.g. Ahmed Ali', // Updated Hint Text
                prefixIcon: Icons.person_outline,
              ),
              const SizedBox(height: 20),

              // Email field
              _buildLabel('Email Address'),
              const SizedBox(height: AppSizes.paddingSM),
              _buildTextField(
                controller: _emailController,
                hintText: 'xyz@gmail.com',
                prefixIcon: Icons.mail_outline,
                keyboardType: TextInputType.emailAddress,
              ),
              if (_emailError != null) ...[
                const SizedBox(height: 6),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    _emailError!,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.error,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 20),

              // Password field
              _buildLabel('Password'),
              const SizedBox(height: AppSizes.paddingSM),
              _buildTextField(
                controller: _passwordController,
                hintText: 'Add capitals, numbers & symbols',
                prefixIcon: null,
                obscureText: _obscurePassword,
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: AppColors.textMuted,
                    size: AppSizes.iconMD,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
              ),
              const SizedBox(height: AppSizes.paddingSM),

              // Password strength indicator
              if (_passwordController.text.isNotEmpty) ...[
                Row(
                  children: List.generate(4, (index) {
                    return Expanded(
                      child: Container(
                        height: 3,
                        margin: EdgeInsets.only(right: index < 3 ? 6 : 0),
                        decoration: BoxDecoration(
                          color: index < _passwordStrength
                              ? _strengthColor()
                              : AppColors.borderMedium,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 6),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    _strengthLabel(),
                    style: AppTextStyles.bodySmall.copyWith(
                      color: _strengthColor(),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: AppSizes.paddingXL),

              // Sign Up button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _isLoading
                      ? null
                      : _onSignUp, // Disable while loading
                  child: _isLoading
                      ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text('Sign Up'),
                ),
              ),
              const SizedBox(height: AppSizes.paddingMD),

              // Already have an account
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account? ',
                    style: AppTextStyles.bodyMuted,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(
                        context,
                      ).pushReplacementNamed(AppRoutes.login);
                    },
                    child: Text('Log in', style: AppTextStyles.linkText),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Divider with "or continue with"
              _buildDividerWithText('or continue with'),
              const SizedBox(height: AppSizes.paddingMD),

              // Google button
              _buildGoogleButton(),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(text, style: AppTextStyles.label),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    IconData? prefixIcon,
    TextInputType? keyboardType,
    bool obscureText = false,
    Widget? suffixIcon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(AppSizes.radiusLG),
        border: Border.all(color: AppColors.borderLight, width: 1),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        style: const TextStyle(fontSize: 15, color: AppColors.textSecondary),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(fontSize: 15, color: AppColors.textHint),
          prefixIcon: prefixIcon != null
              ? Icon(
                  prefixIcon,
                  color: AppColors.textMuted,
                  size: AppSizes.iconMD,
                )
              : null,
          suffixIcon: suffixIcon,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildDividerWithText(String text) {
    return Row(
      children: [
        const Expanded(
          child: Divider(color: AppColors.borderMedium, thickness: 1),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(text, style: AppTextStyles.bodySmall),
        ),
        const Expanded(
          child: Divider(color: AppColors.borderMedium, thickness: 1),
        ),
      ],
    );
  }

  Widget _buildGoogleButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: OutlinedButton(
        onPressed: _isLoading ? null : _handleGoogleSignIn,
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.surfaceLight,
          side: const BorderSide(color: AppColors.borderLight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusLG),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/image copy 9.png',
              height: AppSizes.iconLG,
            ),
            const SizedBox(width: 10),
            Text(
              'Google',
              style: AppTextStyles.bodyLarge.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Google Click Event Handler Function

  Future<void> _handleGoogleSignIn() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // Just call the sign in method. DO NOT navigate here.
      // Riverpod will detect the success and handle navigation globally.
      await _authService.signInWithGoogle();
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e.toString().replaceAll('Exception: ', '');
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_errorMessage ?? 'Google Sign-In failed'),
            backgroundColor: Colors.red,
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
}
