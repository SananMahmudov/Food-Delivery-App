import 'package:food_app/features/%C2%A0personal_info/personal_info_page.dart';
import 'package:food_app/features/auth/login_page/presentation/login_page.dart';
import 'package:food_app/features/auth/sign_up_page/sign_up_page.dart';
import 'package:food_app/features/email_request_page/presentation/email_request_page.dart';
import 'package:food_app/features/email_verification_page/email_vetification_page.dart';
import 'package:food_app/features/home_page/presentation/home_page.dart';
import 'package:food_app/features/onboarding_page/presentation/on_boarding_page.dart';
import 'package:food_app/features/profile_page/presentation/profile_page.dart';
import 'package:food_app/features/restaurant_view/presentation/restaurant_view.dart';
import 'package:food_app/features/splash_page/presentation/splash_page.dart';
import 'package:go_router/go_router.dart'
    show GoRoute, GoRouter, GoRouterState, RouteBase;

class AppRouter {
  static final GoRouter router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (context, GoRouterState state) => const HomePage(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, GoRouterState state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, GoRouterState state) => SignUpPage(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, GoRouterState state) => const ProfilePage(),
      ),
      GoRoute(
        path: '/splash',
        builder: (context, GoRouterState state) => SplashPage(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, GoRouterState state) => OnBoardingPage(),
      ),
      GoRoute(
        path: '/emailverification',
        builder: (context, GoRouterState state) => EmailVerificationPage(),
      ),
      GoRoute(
        path: '/emailrequest',
        builder: (context, GoRouterState state) => EmailRequestPage(),
      ),
      GoRoute(
        path: '/restaurantview',
        builder: (context, GoRouterState state) => RestaurantView(),
      ),
      GoRoute(
        path: '/personalinfo',
        builder: (context, GoRouterState state) => PersonalInfoPage(),
      ),
    ],
  );
}
