import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/login_screen.dart';
import '../screens/home_screen.dart';
import '../screens/create_user_screen.dart';
import '../screens/users_list_screen.dart';

class AppRouter {
  AppRouter._();

  static const String login = '/';
  static const String home = '/home';
  static const String createUser = '/create-user';
  static const String usersList = '/users-list';

  static final GoRouter router = GoRouter(
    initialLocation: login,
    routes: [
      GoRoute(
        path: login,
        name: 'login',
        pageBuilder: (context, state) => _buildPage(
          state,
          const LoginScreen(),
        ),
      ),
      GoRoute(
        path: home,
        name: 'home',
        pageBuilder: (context, state) => _buildPage(
          state,
          const HomeScreen(),
        ),
      ),
      GoRoute(
        path: createUser,
        name: 'createUser',
        pageBuilder: (context, state) => _buildPage(
          state,
          const CreateUserScreen(),
        ),
      ),
      GoRoute(
        path: usersList,
        name: 'usersList',
        pageBuilder: (context, state) => _buildPage(
          state,
          const UsersListScreen(),
        ),
      ),
    ],
  );

  static CustomTransitionPage _buildPage(GoRouterState state, Widget child) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }
}
