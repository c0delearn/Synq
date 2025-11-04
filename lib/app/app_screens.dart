import 'package:flutter/material.dart';
import 'package:synq/presentation/screens/screens.dart';

class AppScreens {
  final String route;
  final IconData icon;
  final String label;
  final int index;
  final Widget screen;

  const AppScreens._({
    required this.route,
    required this.icon,
    required this.label,
    required this.index,
    required this.screen,
  });

  static const home = AppScreens._(
    route: '/',
    icon: Icons.home,
    label: 'Home',
    index: 0,
    screen: HomeScreen(),
  );

  static const favourite = AppScreens._(
    route: '/favourite',
    icon: Icons.favorite_rounded,
    label: 'favourite',
    index: 1,
    screen: FavouriteScreen(),
  );

  static const player = AppScreens._(
    route: '/player',
    icon: Icons.play_circle,
    label: 'player',
    index: 2,
    screen: PlayerScreen(),
  );

  static const all = [home, favourite, player];
}
