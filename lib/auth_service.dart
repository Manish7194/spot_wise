import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/foundation.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // Register a new user
  Future<AuthResponse?> register(String email, String password) async {
    try {
      final AuthResponse response =
          await _supabase.auth.signUp(email: email, password: password);
      return response;
    } on AuthException catch (e) {
      debugPrint("Error in registration: ${e.message}");
      return null;
    } catch (e) {
      debugPrint("Unknown error in registration: $e");
      return null;
    }
  }

  // Sign in an existing user
  Future<AuthResponse?> signIn(String email, String password) async {
    try {
      final AuthResponse response = await _supabase.auth
          .signInWithPassword(email: email, password: password);
      return response;
    } on AuthException catch (e) {
      debugPrint("Error in sign-in: ${e.message}");
      return null;
    } catch (e) {
      debugPrint("Unknown error in sign-in: $e");
      return null;
    }
  }

  // Sign out the current user
  Future<void> signOut() async {
    try {
      await _supabase.auth.signOut();
    } catch (e) {
      debugPrint("Error in signing out: $e");
    }
  }

  // Get the current authenticated user
  Session? getCurrentUser() {
    return _supabase.auth.currentSession;
  }

  // Stream for auth changes (to monitor user state)
  Stream<AuthState> authStateChanges() {
    return _supabase.auth.onAuthStateChange;
  }
}
