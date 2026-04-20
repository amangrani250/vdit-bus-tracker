import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../features/auth/presentation/pages/login_page.dart';
import '../features/auth/presentation/pages/register_page.dart';
import '../features/admin/presentation/pages/admin_dashboard.dart';
import '../features/driver/presentation/pages/driver_dashboard.dart';
import '../features/student/presentation/pages/student_dashboard.dart';
import '../features/splash/presentation/pages/splash_page.dart';
import '../providers/auth_provider.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final authAsync = ref.read(authStateProvider);
      final profileAsync = ref.read(userProfileProvider);
      
      // While auth is still being initialized, stay on splash
      if (authAsync.isLoading) {
        return null;
      }

      final auth = authAsync.value;
      final loggingIn = state.matchedLocation == '/login';
      final registering = state.matchedLocation == '/register';

      // 1. If not logged in, go to login (unless already there or registering)
      if (auth == null || auth.session == null) {
        if (loggingIn || registering) return null;
        return '/login';
      }

      // 2. If logged in but profile is still loading, stay on splash
      if (profileAsync.isLoading) {
        return '/';
      }

      // 3. If logged in and profile is ready, redirect to correct dashboard
      final profile = profileAsync.value;
      if (profile != null) {
        final String rolePath;
        switch (profile.role) {
          case 'admin':
            rolePath = '/admin';
            break;
          case 'driver':
            rolePath = '/driver';
            break;
          case 'student':
            rolePath = '/student';
            break;
          default:
            rolePath = '/login';
        }

        // If at splash or login/register, go to dashboard
        if (state.matchedLocation == '/' || loggingIn || registering) {
          return rolePath;
        }

        // Otherwise, allow the navigation
        return null;
      }

      // Default: If something is wrong with profile but we are authed, try login
      return loggingIn || registering ? null : '/login';
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: '/admin',
        builder: (context, state) => const AdminDashboard(),
      ),
      GoRoute(
        path: '/driver',
        builder: (context, state) => const DriverDashboard(),
      ),
      GoRoute(
        path: '/student',
        builder: (context, state) => const StudentDashboard(),
      ),
    ],
  );
});
