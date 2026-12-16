import 'package:cleaning_customer_app/Authentication/ForgotPassword/ForgotPassword.dart';
import 'package:cleaning_customer_app/Authentication/Login/Login.dart';
import 'package:cleaning_customer_app/Onboarding/OnboardingScreen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Routes {
  // Route names constants
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String forgotPassword = '/forgotPassword';



  static final GoRouter router = GoRouter(
    initialLocation: onboarding,
    routes: [
      GoRoute(
        path: onboarding,
        name: 'onboarding',
        builder: (BuildContext context, GoRouterState state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: login,
        name: 'login',
        builder: (BuildContext context, GoRouterState state) => const LoginScreen(),
      ),
      GoRoute(
        path: forgotPassword,
        name: 'forgotPassword',
        builder: (BuildContext context, GoRouterState state) => const ForgotPassword(),
      ),

    ],
  );
}
