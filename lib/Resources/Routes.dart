import 'package:cleaning_customer_app/Onboarding/OnboardingScreen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Routes {
  // Route names constants
  static const String onboarding = '/onboarding';



  static final GoRouter router = GoRouter(
    initialLocation: onboarding,
    routes: [
      GoRoute(
        path: onboarding,
        name: 'onboarding',
        builder: (BuildContext context, GoRouterState state) => const OnboardingScreen(),
      ),

    ],
  );
}
