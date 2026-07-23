import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// 1. Create a StreamProvider that listens to Supabase Auth state changes
final authStateProvider = StreamProvider<AuthState>((ref) {
  return Supabase.instance.client.auth.onAuthStateChange;
});

// 2. Create a simple provider to get the current user session easily
final currentUserProvider = Provider<User?>((ref) {
  // We watch the stream so this updates automatically
  final authState = ref.watch(authStateProvider);
  return authState.value?.session?.user;
});
