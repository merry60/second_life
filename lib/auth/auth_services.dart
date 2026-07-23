import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/foundation.dart';

class AuthService {
  final _supabase = Supabase.instance.client;

  Future<void> signUpWithEmail({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      await _supabase.auth.signUp(
        email: email,
        password: password,
        data: {'name': name, 'role': 'customer'},
      );
    } catch (e) {
      throw Exception('Sign up failed: $e');
    }
  }

  // --- UPDATE PROFILE FLOW ---
  // --- UPDATE PROFILE FLOW ---
  Future<void> updateProfile({
    required String city,
    String? bio, // Optional
    String? avatarUrl,
    required String name, // Optional
  }) async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) throw Exception('No user logged in');

      // 🚀 Yahan .update() ki jagah .upsert() use kiya hai
      // aur 'id': user.id pass karna lazmi hai!
      await _supabase.from('profiles').upsert({
        'id': user
            .id, // Yeh add karna zaroori tha taake DB ko pata chalay kiski row banani hai
        'city': city,
        if (bio != null) 'bio': bio,
        if (avatarUrl != null) 'avatar_url': avatarUrl,
        'profile_complete': true,
        'name': name,
      });
    } catch (e) {
      throw Exception('Failed to update profile: $e');
    }
  }

  // --- VERIFY OTP FLOW ---
  Future<void> verifyOTP({required String email, required String code}) async {
    try {
      final response = await _supabase.auth.verifyOTP(
        type: OtpType.signup,
        token: code,
        email: email,
      );

      if (response.user == null) {
        throw Exception('Verification failed. Try again.');
      }
    } catch (e) {
      throw Exception('Invalid code. Please check and try again.');
    }
  }

  // --- LOGIN FLOW ---
  Future<void> loginWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      await _supabase.auth.signInWithPassword(email: email, password: password);
    } catch (e) {
      throw Exception('Invalid email or password.');
    }
  }

  // --- CHECK PROFILE STATUS ---
  Future<bool> isProfileComplete() async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) return false;

      final data = await _supabase
          .from('profiles')
          .select('profile_complete')
          .eq('id', user.id)
          .single();

      return data['profile_complete'] ?? false;
    } catch (e) {
      return false;
    }
  }

  // --- LOGOUT FLOW ---
  Future<void> signOut() async {
    try {
      await _supabase.auth.signOut();
    } catch (e) {
      throw Exception('Failed to log out: $e');
    }
  }

  Future<AuthResponse?> signInWithGoogle() async {
    try {
      if (kIsWeb) {
        // --- WEB FLOW ---
        await _supabase.auth.signInWithOAuth(
          OAuthProvider.google,
          redirectTo: 'http://localhost:59987',
        );
        return null;
      } else {
        // --- NATIVE MOBILE FLOW (Android/iOS) ---
        final googleUser = await GoogleSignIn.instance.authenticate();

        // 🚨 YEH NULL CHECK LAZMI HAI: Agar user popup cancel kar de
        if (googleUser == null) {
          throw Exception('Google Sign-In was cancelled.');
        }

        final googleAuth = await googleUser.authentication;
        final idToken = googleAuth.idToken;

        if (idToken == null) {
          throw Exception('No ID Token found from Google Sign-In.');
        }

        return await _supabase.auth.signInWithIdToken(
          provider: OAuthProvider.google,
          idToken: idToken,
        );
      }
    } catch (e) {
      // General catch for any type of error
      throw Exception('Google Sign-In failed: $e');
    }
  }
}
