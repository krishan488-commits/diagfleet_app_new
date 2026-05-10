import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/screens/login_screen.dart';
import '../features/auth/screens/register_screen.dart';
import '../features/auth/screens/splash_screen.dart';
import '../layout/master_dashboard.dart';

class AppRoutes {
  static const splash = '/splash';
  static const login = '/login';
  static const register = '/register';
  static const admin = '/admin';
  static const users = '/users';
  static const approvals = '/approvals';
  static const territories = '/territories';
  static const finance = '/finance';
  static const reports = '/reports';
  static const settings = '/settings';

  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(
        path: splash,
        pageBuilder: (context, state) => _fade(state, const SplashScreen()),
      ),
      GoRoute(
        path: login,
        pageBuilder: (context, state) => _fade(state, LoginScreen()),
      ),
      GoRoute(
        path: register,
        pageBuilder: (context, state) => _fade(state, RegisterScreen()),
      ),
      ShellRoute(
        pageBuilder: (context, state, child) {
          return _fade(
            state,
            const MasterDashboard(role: 'ADM'),
          );
        },
        routes: [
          GoRoute(path: admin, pageBuilder: (context, state) => _fade(state, const SizedBox.shrink())),
          GoRoute(path: users, pageBuilder: (context, state) => _fade(state, const SizedBox.shrink())),
          GoRoute(path: approvals, pageBuilder: (context, state) => _fade(state, const SizedBox.shrink())),
          GoRoute(path: territories, pageBuilder: (context, state) => _fade(state, const SizedBox.shrink())),
          GoRoute(path: finance, pageBuilder: (context, state) => _fade(state, const SizedBox.shrink())),
          GoRoute(path: reports, pageBuilder: (context, state) => _fade(state, const SizedBox.shrink())),
          GoRoute(path: settings, pageBuilder: (context, state) => _fade(state, const SizedBox.shrink())),
        ],
      ),
    ],
  );

  static CustomTransitionPage<void> _fade(GoRouterState state, Widget child) {
    return CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 220),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
          child: child,
        );
      },
    );
  }
}
