import 'package:flutter/material.dart';
import 'package:second_life/screens/email_verification_screen.dart';

import '../screens/splash_screen.dart';
import '../screens/onboarding_screen.dart';
import '../screens/login_screen.dart';
import '../screens/signup_screen.dart';
import '../screens/forgot_password_screen.dart';
import '../screens/check_email_screen.dart';
import '../screens/reset_password_screen.dart';
import '../screens/google_signin_loading_screen.dart';
import '../screens/profile_setup_screen.dart';
import '../screens/welcome_back_screen.dart';
import '../screens/buyer_home_screen.dart';
import '../screens/seller_inventory_screen.dart';

import 'app_routes.dart';

/// Centralized router that maps route names to screen widgets.
/// Import this in `main.dart` and pass [AppRouter.routes] to MaterialApp.
class AppRouter {
  AppRouter._(); // Prevent instantiation

  /// The first route the app loads.
  static const String initialRoute = AppRoutes.splash;

  /// Named-route table consumed by [MaterialApp.routes].
  static Map<String, WidgetBuilder> get routes => {
    AppRoutes.splash: (_) => const SplashScreen(),
    AppRoutes.onboarding: (_) => const OnboardingScreen(),
    AppRoutes.login: (_) => const LoginScreen(),
    AppRoutes.signup: (_) => const SignUpScreen(),
    AppRoutes.forgotPassword: (_) => const ForgotPasswordScreen(),
    AppRoutes.checkEmail: (_) => const CheckEmailScreen(),
    AppRoutes.resetPassword: (_) => const ResetPasswordScreen(),
    AppRoutes.googleSignIn: (_) => const GoogleSignInLoadingScreen(),
    AppRoutes.profileSetup: (_) => const ProfileSetupScreen(),
    AppRoutes.welcomeBack: (_) => const WelcomeBackScreen(),
    AppRoutes.buyerHome: (_) => const BuyerHomeScreen(),
    AppRoutes.sellerInventory: (_) => const SellerInventoryScreen(),
    AppRoutes.emailVerification: (_) => const VerificationScreen(),
  };
}
