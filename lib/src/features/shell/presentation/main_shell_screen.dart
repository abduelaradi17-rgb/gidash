import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../core/theme/gidash_brand.dart';
import '../../../features/admin/presentation/admin_dashboard_screen.dart';
import '../../../features/common/widgets/gidash_bottom_nav.dart';
import '../../../features/favorites/presentation/favorites_screen.dart';
import '../../../features/home/presentation/home_feed_screen.dart';
import '../../../features/listing/presentation/create_listing_screen.dart';
import '../../../features/my_listings/presentation/my_listings_screen.dart';
import '../../../features/profile/presentation/profile_placeholder_screen.dart';

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _index = 0;

  static const _titles = [
    'الرئيسية',
    'المفضلة',
    'إعلاناتي',
    'حسابي',
  ];

  final _screens = const [
    HomeFeedScreen(),
    FavoritesScreen(),
    MyListingsScreen(),
    ProfilePlaceholderScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(_titles[_index]),
          title: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  'assets/branding/gidash_icon.jpeg',
                  height: 26,
                  width: 26,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 26,
                    width: 26,
                    color: GidashBrand.primaryPurple,
                    child: const Icon(Icons.store, size: 16, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(_titles[_index]),
            ],
          ),
          actions: [
            if (GidashScope.of(context).auth.currentUser?.role.name == 'admin')
              IconButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const AdminDashboardScreen()),
                  );
                },
                icon: const Icon(Icons.admin_panel_settings),
              ),
          ],
        ),
        body: IndexedStack(index: _index, children: _screens),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const CreateListingScreen()),
            );
          },
          icon: const Icon(Icons.add),
          label: const Text('إضافة إعلان'),
        ),
        bottomNavigationBar: GidashBottomNav(
          currentIndex: _index,
          onTap: (newIndex) => setState(() => _index = newIndex),
        ),
      ),
    );
  }
}
