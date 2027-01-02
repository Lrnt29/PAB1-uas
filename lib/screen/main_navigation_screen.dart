import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../theme/app_theme.dart';
import '../providers/auth_provider.dart';
import 'eksplor_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<String> _titles = const [
    'DisCafery',
    'Pencarian & Filter',
    'Rekomendasi Kafe',
    'Kafe Favorit',
  ];

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;

    final List<Widget> screens = [
      EksplorScreen(user: user),

      const Center(child: Text('Halaman Pencarian & Filter')),

      const Center(child: Text('Halaman Rekomendasi Kafe')),

      const Center(child: Text('Halaman Kafe Favorit')),
    ];

    return Scaffold(
      // AppBar utama disembunyikan pada halaman Eksplor
      // karena EksplorScreen sudah memiliki AppBar sendiri.
      appBar: _currentIndex == 0
          ? null
          : AppBar(
              title: Text(
                _titles[_currentIndex],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),

      // Menampilkan halaman sesuai tab yang dipilih.
      body: SafeArea(child: screens[_currentIndex]),

      // Navigasi bawah.
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,

        indicatorColor: AppColors.secondary.withValues(alpha: 0.4),

        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: AppColors.primary),
            label: 'Beranda',
          ),

          NavigationDestination(
            icon: Icon(Icons.search_outlined),
            selectedIcon: Icon(Icons.search, color: AppColors.primary),
            label: 'Cari',
          ),

          NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined),
            selectedIcon: Icon(Icons.auto_awesome, color: AppColors.primary),
            label: 'Rekomendasi',
          ),

          NavigationDestination(
            icon: Icon(Icons.favorite_outline),
            selectedIcon: Icon(Icons.favorite, color: AppColors.primary),
            label: 'Favorit',
          ),
        ],
      ),
    );
  }
}
