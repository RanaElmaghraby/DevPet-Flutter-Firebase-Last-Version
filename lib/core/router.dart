import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/build/build_screen.dart';
import '../screens/dashboard/dashboard_data.dart';
import '../screens/dashboard/dashboard_screen.dart';
import '../screens/learning/learning_screen.dart';
import '../screens/learning/quiz_screen.dart';
import '../screens/onboarding/welcome_screen.dart';
import '../screens/problems/problems_screen.dart';
import '../services/database_service.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',

  // Authentication guard
  redirect: (context, state) {
    final isLoggedIn = FirebaseAuth.instance.currentUser != null;

    final location = state.matchedLocation;

    const authRoutes = [
      '/',
      '/login',
      '/register',
    ];

    const protectedRoutes = [
      '/dashboard',
      '/learn',
      '/quiz',
      '/build',
      '/problems',
    ];

    final isAuthPage = authRoutes.contains(location);
    final isProtected = protectedRoutes.contains(location);

    if (!isLoggedIn && isProtected) {
      return '/login';
    }

    if (isLoggedIn && isAuthPage) {
      return '/dashboard';
    }

    return null;
  },

  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const WelcomeScreen(),
    ),

    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),

    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),

    GoRoute(
      path: '/dashboard',
      builder: (context, state) {
        final user = FirebaseAuth.instance.currentUser;

        if (user == null) {
          return const LoginScreen();
        }

        return StreamBuilder<DashboardData>(
          stream: DatabaseService().getUserData(user.uid),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const Scaffold(
                body: Center(
                  child: Text('Unable to load user data'),
                ),
              );
            }

            if (!snapshot.hasData) {
              return const Scaffold(
                body: Center(
                  child: CircularProgressIndicator(),
                ),
              );
            }

            return DashboardScreen(data: snapshot.data!);
          },
        );
      },
    ),

    GoRoute(
      path: '/learn',
      builder: (context, state) => const LearningScreen(),
    ),

    GoRoute(
      path: '/quiz',
      builder: (context, state) {
        final topic = state.extra;

        if (topic is! String) {
          return const LearningScreen();
        }

        return QuizScreen(topic: topic);
      },
    ),

    GoRoute(
      path: '/build',
      builder: (context, state) => const BuildScreen(),
    ),

    GoRoute(
      path: '/problems',
      builder: (context, state) => const ProblemsScreen(),
    ),
  ],
);