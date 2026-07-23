/// Centralized route name constants for the Second Life app.
/// Use these constants instead of hardcoded strings to avoid typos.
class AppRoutes {
  AppRoutes._(); // Prevent instantiation

  // ── Auth Flow ──
  static const String createListing = '/create_listing';
  static const String authGate = '/auth_gate';
  static const String splash = '/splash';
  static const String emailVerification = '/email_verification';
  static const String onboarding = '/onboarding';
  static const String signup = '/signup';
  static const String login = '/login';
  static const String forgotPassword = '/forgot_password';
  static const String checkEmail = '/check_email';
  static const String verifyOtp = '/verify_otp';
  static const String resetPassword = '/reset_password';
  static const String googleSignIn = '/google_signin';
  static const String sellerProfileScreen = '/seller_profile';
  static const String sellerInventory = '/seller_inventory';
  static const String orderHistory = '/order_history';

  // ── Profile Setup ──
  static const String profileSetup = '/profile_setup';
  static const String welcomeBack = '/welcome_back';

  // ── Buyer ──
  static const String buyerHome = '/buyer_home';

  // ── Seller ──
}
