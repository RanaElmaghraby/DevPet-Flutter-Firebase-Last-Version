import 'package:go_router/go_router.dart';
import '../screens/dashboard/dashboard_data.dart';
import '../screens/dashboard/dashboard_screen.dart';
import '../screens/onboarding/welcome_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',

  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) {
        return const WelcomeScreen();
      },
    ),

    GoRoute(
      path: '/login',
      builder: (context, state) {
        return const LoginScreen();
      },
    ),

    GoRoute(
      path: '/register',
      builder: (context, state) {
        return const RegisterScreen();
      },
    ),


   GoRoute(
      path: '/dashboard',
      builder: (context, state) {
       final data = state.extra;
       return DashboardScreen(data: data is DashboardData ? data : const DashboardData(),);
    },
   ),
  ],
);
