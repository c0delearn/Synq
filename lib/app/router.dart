import 'package:go_router/go_router.dart';
import 'app_screens.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: AppScreens.home.route,
      builder: (context, state) => AppScreens.home.screen,
    ),
    GoRoute(
      path: AppScreens.player.route,
      builder: (context, state) => AppScreens.player.screen,
    ),
    GoRoute(
      path: AppScreens.favourite.route,
      builder: (context, state) => AppScreens.favourite.screen,
    ),
  ],
);
