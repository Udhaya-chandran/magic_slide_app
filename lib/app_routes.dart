import 'package:go_router/go_router.dart';
import 'package:magicslides_app/features/authentication/login_screen.dart';
import 'package:magicslides_app/features/authentication/signup_screen.dart';
import 'package:magicslides_app/features/home/home_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final appRouter = GoRouter(
  // redirect: (context, state) {
  //   final session = Supabase.instance.client.auth.currentSession;
  //   final loggingIn = state.matchedLocation == '/login' || state.matchedLocation == '/signup';

  //   //not logged
  //   if (session == null && !loggingIn) {
  //     return '/login';
  //   }

  //   //alredy logged
  //   if (session != null && loggingIn) {
  //     return '/home';
  //   }

  //   return null;
  // },
  initialLocation: '/home',
  routes: [
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    GoRoute(path: '/signup', builder: (context, state) => const SignupScreen()),
    GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
  ],
);
