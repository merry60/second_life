import 'package:supabase_flutter/supabase_flutter.dart';
import '../routes/app_routes.dart';

/// Centralized authentication state checker.
/// Determines where the user should be routed on app startup.
class AuthService {
  AuthService._();

  static final _client = Supabase.instance.client;

  /// Returns the appropriate route based on the current auth state:
  /// - First-time / never signed up → SignUp screen
  /// - Logged out (returning user) → Login screen
  /// - Logged in (active session)  → Buyer Home screen
  static String getInitialRoute() {
    final session = _client.auth.currentSession;

    if (session != null) {
      // User has an active session → go straight to home
      return AppRoutes.buyerHome;
    }

    // Check if a user has ever logged in before (Supabase stores the user
    // even after sign-out until the session is fully cleared).
    final currentUser = _client.auth.currentUser;
    if (currentUser != null) {
      // Returning user who logged out → show login
      return AppRoutes.login;
    }

    // Brand-new user / first-time cold start → show sign up
    return AppRoutes.signup;
  }

  /// Convenience getter: is the user currently authenticated?
  static bool get isLoggedIn => _client.auth.currentSession != null;

  /// Signs the user out and returns the route to navigate to.
  static Future<String> signOut() async {
    await _client.auth.signOut();
    return AppRoutes.login;
  }
}
