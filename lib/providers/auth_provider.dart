// lib/providers/auth_provider.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;
import '../models/user_model.dart';
import '../services/auth_service.dart';

part 'auth_provider.g.dart';

@riverpod
AuthService authService(AuthServiceRef ref) {
  return AuthService();
}

@riverpod
Stream<sb.AuthState> authState(AuthStateRef ref) {
  final service = ref.watch(authServiceProvider);
  return service.authStateChanges;
}

@riverpod
sb.User? authUser(AuthUserRef ref) {
  final state = ref.watch(authStateProvider).value;
  return state?.session?.user;
}

@riverpod
Future<UserModel?> userProfile(UserProfileRef ref) async {
  final user = ref.watch(authUserProvider);
  if (user == null) return null;
  final service = ref.read(authServiceProvider);
  return await service.getUserProfile(user.id);
}