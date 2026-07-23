import 'package:flutter/material.dart';
import 'package:second_life/screens/auth_gate.dart';
import 'package:second_life/screens/create_listing_screen.dart';
import 'package:second_life/screens/email_verification_screen.dart';
import 'package:second_life/screens/order_history_screen.dart';
import 'package:second_life/screens/seller_profile_screen.dart';

import '../screens/splash_screen.dart';
import '../screens/onboarding_screen.dart';
import '../screens/login_screen.dart';
import '../screens/signup_screen.dart';
import '../screens/forgot_password_screen.dart';
import '../screens/check_email_screen.dart';
import '../screens/verify_otp_screen.dart';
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
  static const String initialRoute = AppRoutes.authGate;

  /// Named-route table consumed by [MaterialApp.routes].
  /// Routes that DON'T need arguments go here.
  static Map<String, WidgetBuilder> get routes => {
    AppRoutes.sellerProfileScreen: (_) => const SellerProfileScreen(),
    AppRoutes.createListing: (_) => const CreateListingScreen(),
    AppRoutes.authGate: (_) => const AuthGate(),
    AppRoutes.splash: (_) => const SplashScreen(),
    AppRoutes.onboarding: (_) => const OnboardingScreen(),
    AppRoutes.login: (_) => const LoginScreen(),
    AppRoutes.signup: (_) => const SignUpScreen(),
    AppRoutes.forgotPassword: (_) => const ForgotPasswordScreen(),
    AppRoutes.resetPassword: (_) => const ResetPasswordScreen(),
    AppRoutes.googleSignIn: (_) => const GoogleSignInLoadingScreen(),
    AppRoutes.profileSetup: (_) => const ProfileSetupScreen(),
    AppRoutes.welcomeBack: (_) => const WelcomeBackScreen(),
    AppRoutes.buyerHome: (_) => const BuyerHomeScreen(),
    AppRoutes.sellerInventory: (_) => const SellerInventoryScreen(),
    AppRoutes.emailVerification: (_) => const VerificationScreen(),
    AppRoutes.orderHistory: (_) => const OrderHistoryScreen(),
  };

  /// Handles routes that require arguments (e.g., email for OTP).
  /// Pass this to [MaterialApp.onGenerateRoute].
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.checkEmail:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const CheckEmailScreen(),
        );

      case AppRoutes.verifyOtp:
        final email = settings.arguments as String? ?? '';
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => VerifyOtpScreen(email: email),
        );

      default:
        return null; // Falls back to the `routes` map
    }
  }
}
