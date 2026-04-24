import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ping_me/core/auth/auth_notifier.dart';
import 'package:ping_me/core/common/splash_screen.dart';
import 'package:ping_me/core/utills/chat_utills.dart';
import 'package:ping_me/features/chat/bloc/chat_bloc.dart';
import 'package:ping_me/features/chat/bloc/chat_event.dart';
import 'package:ping_me/features/chat/repository/chat_repository.dart';
import 'package:ping_me/features/chat/view/chat_screen.dart';
import 'package:ping_me/features/home/view/home_page.dart';
import 'package:ping_me/features/login/view/login_page.dart';
import 'package:ping_me/features/signup/view/signup_page.dart';

class AppRouter {
  final AuthNotifier authNotifier;

  AppRouter(this.authNotifier);

  late final GoRouter router = GoRouter(
    initialLocation: '/splash',
    refreshListenable: authNotifier,

    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/chat',
        builder: (context, state) {
          final receiverId = state.extra as String;

          final currentUser = FirebaseAuth.instance.currentUser!;
          final chatId = getChatId(currentUser.uid, receiverId);

          return BlocProvider(
            create: (_) =>
                ChatBloc(repository: ChatRepository(FirebaseFirestore.instance))
                  ..add(LoadMessageEvent(chatId)),
            child: ChatScreen(chatId: receiverId),
          );
        },
      ),
    ],

    redirect: (context, state) {
      final user = authNotifier.user;

      final isSplash = state.matchedLocation == '/splash';
      final isLogin = state.matchedLocation == '/login';
      final isSignup = state.matchedLocation == '/signup';

      // ❌ If still null, go to login (don’t wait forever)
      if (user == null) {
        return (isLogin || isSignup) ? null : '/login';
      }

      // ✅ If logged in, avoid splash/login
      if (isSplash || isLogin || isSignup) {
        return '/home';
      }

      return null;
    },
  );
}
