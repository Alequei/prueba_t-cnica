import 'package:flutter/material.dart';

import '../../../shared/widgets/app_icon.dart';

class BottomNav extends StatelessWidget {
  const BottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),

      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        height: 70,
        color: Colors.white.withValues(alpha: .1),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(icon: 'assets/icons/home.svg', label: 'Home'),
            _NavItem(icon: 'assets/icons/play-circle.svg', label: 'Search'),
            _NavItem(icon: 'assets/icons/add-square.svg', label: 'Profile'),
            _NavItem(icon: 'assets/icons/search-normal.svg', label: 'Settings'),
            _NavItem(
              icon: 'assets/icons/notifications.svg',
              label: 'Notifications',
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.icon, required this.label});
  final String label;
  final String icon;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppIcon(path: icon, color: Colors.white.withValues(alpha: .7)),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: .7),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
