import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:synq/app/app_screens.dart';

class AppBottomNavBar extends StatefulWidget {
  final int currentIndex;

  const AppBottomNavBar({super.key, required this.currentIndex});

  @override
  State<AppBottomNavBar> createState() => _AppBottomNavBarState();
}

class _AppBottomNavBarState extends State<AppBottomNavBar> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.currentIndex;
  }

  void _onTap(int index) {
    if (index == _currentIndex) return;
    setState(() => _currentIndex = index);
    final screen = AppScreens.all[index];
    context.go(screen.route);
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: _currentIndex,
      onTap: _onTap,
      items: [
        BottomNavigationBarItem(
          icon: Icon(AppScreens.home.icon),
          label: AppScreens.home.label,
        ),
        BottomNavigationBarItem(
          icon: Icon(AppScreens.favourite.icon),
          label: AppScreens.favourite.label,
        ),
      ],
    );
  }
}
