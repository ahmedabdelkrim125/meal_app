import 'package:go_router/go_router.dart';
import 'package:test_app/core/router/routes_names.dart';
import 'package:test_app/features/home/ui/view/home_screen.dart';
import 'package:test_app/features/on_boarding/ui/view/on_boarding_screen.dart';
import 'package:test_app/features/auth/login_screen.dart';
import 'package:test_app/features/auth/register_screen.dart'; // ✅ استورد صفحة التسجيل
import 'package:test_app/features/splash/ui/splash_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: Routes.splash,
  routes: [
    GoRoute(
      path: Routes.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: Routes.onBoarding,
      builder: (context, state) => const OnBoardingScreen(),
    ),
    GoRoute(
      path: Routes.login,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: Routes.register,
      builder: (context, state) => const RegisterScreen(),
    ),
    GoRoute(
      path: Routes.home,
      builder: (context, state) => const HomeScreen(),
    ),
  ],
);
