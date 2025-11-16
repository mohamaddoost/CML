// lib/core/routing/app_router.dart  (یا مسیر فعلی فایلت)
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cml/features/auth/login/view/login_page.dart';
import 'package:cml/features/splash/view/splash_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashPage()),
      GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
      // GoRoute(path: '/home', builder: ...), // حتماً route های دیگه رو هم تعریف کن
    ],
  );

  // helper methods
  static void goLogin(BuildContext context) => GoRouter.of(context).go('/login');
  static void goHome(BuildContext context) => GoRouter.of(context).go('/home');
}
