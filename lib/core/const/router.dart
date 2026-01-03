import 'package:dharmayana/features/auth/components/enter_cityLocation_manually.dart';
import 'package:dharmayana/features/auth/pages/onbording_screen.dart';
import 'package:dharmayana/features/home/pages/home_screen.dart';

import 'package:go_router/go_router.dart';

enum Routes { onboardingScreen, homeScreen, nativeRegionScreen, manualCityEntryScreen }

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: Routes.onboardingScreen.name,
      builder: (context, state) => OnboardingScreen(),
    ),
    GoRoute(
      path: '/homeScreen',
      name: Routes.homeScreen.name,
      builder: (context, state) => HomeScreen(),
    ),
    GoRoute(
      path: '/manualCityEntryScreen',
      name: Routes.manualCityEntryScreen.name,
      builder: (context, state) => ManualCityEntryScreen(),
    ),
  ],
);
