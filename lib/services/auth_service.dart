import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../core/constants/app_constants.dart';
import '../core/constants/supabase_constants.dart';
import '../core/errors/error_handler.dart';
import '../core/errors/app_exception.dart';
import '../models/user_model.dart';
import 'supabase_service.dart';
import 'storage_service.dart';

class AuthService {
  final _client = SupabaseService.client;
  final _storage = StorageService();

  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _client.auth.signInWithPassword(
        email: email.trim(),
        password: password,
      );

      if (response.user == null) {
        throw const AppAuthException(
            message: 'Login failed. Please try again.');
      }

      final user = await getUserProfile(response.user!.id);

      // Save role and user info locally
      await _storage.saveString(AppConstants.keyUserRole, user.role);
      await _storage.saveString(AppConstants.keyUserId, user.id);

      return user;
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }

  Future<UserModel> signUp({
    required String email,
    required String password,
    required String role,
    required String fullName,
  }) async {
    try {
      final response = await _client.auth.signUp(
        email: email.trim(),
        password: password,
        data: {
          'role': role,
          'full_name': fullName,
        },
      );

      if (response.user == null) {
        throw const AppAuthException(message: 'Registration failed.');
      }

      // Wait for trigger to create user profile
      await Future.delayed(const Duration(milliseconds: 500));

      final user = await getUserProfile(response.user!.id);
      return user;
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }

  Future<void> signOut() async {
    try {
      await _client.auth.signOut();
      await _storage.clear();
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }

  Future<UserModel> getUserProfile(String userId) async {
    final response = await _client
        .from(SupabaseConstants.tableUsers)
        .select()
        .eq(SupabaseConstants.colId, userId)
        .single();

    return UserModel.fromJson(response);
  }

  Future<UserModel?> getCurrentUser() async {
    try {
      final uid = SupabaseService.currentUserId;
      if (uid == null) return null;
      return await getUserProfile(uid);
    } catch (e) {
      return null;
    }
  }

  Future<void> resetPassword(String email) async {
    try {
      await _client.auth.resetPasswordForEmail(email.trim());
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }

  Future<UserModel> signInWithGoogle() async {
    try {
      // Note: On Android, you need to configure the SHA-1 and Client ID in Google Cloud Console
      // and enable Google Auth in Supabase Dashboard.
      final googleSignIn = GoogleSignIn();
      final googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        throw const AppAuthException(message: 'Google Sign-In cancelled');
      }

      final googleAuth = await googleUser.authentication;
      final accessToken = googleAuth.accessToken;
      final idToken = googleAuth.idToken;

      if (idToken == null) {
        throw const AppAuthException(message: 'No ID Token found.');
      }

      final response = await _client.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: idToken,
        accessToken: accessToken,
      );

      if (response.user == null) {
        throw const AppAuthException(
            message: 'Supabase Google Sign-In failed.');
      }

      // Handle User Profile
      UserModel user;
      try {
        user = await getUserProfile(response.user!.id);
      } catch (e) {
        // Create new student profile for first-time Google users
        user = UserModel(
          id: response.user!.id,
          email: response.user!.email!,
          fullName: response.user!.userMetadata?['full_name'] ??
              googleUser.displayName ??
              'New User',
          role: AppConstants.roleStudent,
          createdAt: DateTime.now(),
        );

        await _client.from(SupabaseConstants.tableUsers).insert(user.toJson());
      }

      await _storage.saveString(AppConstants.keyUserRole, user.role);
      await _storage.saveString(AppConstants.keyUserId, user.id);

      return user;
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }

  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;
}
