import 'package:dharmayana/home/pages/home_screen.dart';
import 'package:go_router/go_router.dart';

enum Routes { splashScreen, homeScreen }

final GoRouter router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      name: Routes.splashScreen.name,
      builder: (context, state) => HomeScreen(),
    ),
  ],
);
