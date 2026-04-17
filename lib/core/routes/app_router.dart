import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:ping_me/core/auth/auth_notifier.dart';
import 'package:ping_me/features/home/view/home_page.dart';
import 'package:ping_me/features/login/view/login_page.dart';

class AppRouter {
  static final authNotifier = AuthNotifier();
  static final router = GoRouter(
    initialLocation: '/login',
    refreshListenable: authNotifier,
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
    ],
    redirect: (context, state) {
      final user = FirebaseAuth.instance.currentUser;
      final logginIn = state.matchedLocation == '/login';

      if (user == null) {
        return logginIn ? null : '/login';
      }
      if (logginIn) {
        return '/home';
      }
      return null;
    },
  );
}
