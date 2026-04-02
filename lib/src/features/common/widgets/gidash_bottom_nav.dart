import 'package:flutter/material.dart';

class GidashBottomNav extends StatelessWidget {
  const GidashBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: onTap,
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home), label: 'الرئيسية'),
        NavigationDestination(icon: Icon(Icons.favorite), label: 'المفضلة'),
        NavigationDestination(icon: Icon(Icons.store), label: 'إعلاناتي'),
        NavigationDestination(icon: Icon(Icons.person), label: 'حسابي'),
      ],
    );
  }
}
