import 'package:flutter_drift_db/features/auth/screens/login_screen.dart';
import 'package:flutter_drift_db/features/auth/screens/registration_screen.dart';
import 'package:flutter_drift_db/features/auth/screens/users_screen.dart';
import 'package:flutter_drift_db/features/chat/screens/chat_list_screen.dart';
import 'package:flutter_drift_db/features/chat/screens/chat_screen.dart';
import 'package:flutter_drift_db/features/home/screens/home_screen.dart';
import 'package:flutter_drift_db/features/splash/screens/splash_screen.dart';
import 'package:flutter_drift_db/features/transaction/presentation/transaction_page.dart';
import 'package:flutter_drift_db/test_connectivity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        name: '/splash',
        builder: (context, state) {
          return const SplashScreen();
        },
      ),
      GoRoute(
        path: '/register',
        name: '/register',
        builder: (context, state) {
          return const RegistrationScreen();
        },
      ),
      GoRoute(
        path: '/login',
        name: '/login',
        builder: (context, state) {
          return const LoginScreen();
        },
      ),
      GoRoute(
        path: '/home',
        name: '/home',
        builder: (context, state) {
          return const HomeScreen();
        },
      ),
      GoRoute(
        path: '/transactions',
        name: '/transactions',
        builder: (context, state) {
          final userId = state.extra as int;
          return TransactionPage(userId: userId);
        },
      ),
      GoRoute(
        path: '/chat-list',
        name: '/chat-list',
        builder: (context, state) {
          return const ChatListScreen();
        },
      ),
      GoRoute(
        path: '/chat',
        name: '/chat',
        builder: (context, state) {
          final args = state.extra as Map<String, dynamic>;
          return ChatScreen(
            name: args['name'] as String,
            roomId: args['roomId'] as String? ?? 'global_room',
          );
        },
      ),
      GoRoute(
        path: '/users',
        name: '/users',
        builder: (context, state) {
          return const UsersScreen();
        },
      ),
      GoRoute(
        path: '/test',
        name: '/test',
        builder: (context, state) {
          return TestConnectivity();
        },
      ),
    ],
  );
});
