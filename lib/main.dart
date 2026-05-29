import 'package:flutter/material.dart';

import 'presentation/screens/dashboard_screen.dart';
import 'presentation/screens/pets_screen.dart';
import 'presentation/screens/diet_screen.dart';
import 'presentation/screens/health_screen.dart';
import 'presentation/screens/community_screen.dart';
import 'application/providers/navigation_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Huellitas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFDF7A5F)),
        useMaterial3: true,
      ),
      home: const MainLayout(),
    );
  }
}

class MainLayout extends ConsumerWidget {
  const MainLayout({super.key});

  final List<Widget> _screens = const [
    DashboardScreen(),
    PetsScreen(),
    DietScreen(),
    HealthScreen(),
    CommunityScreen(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(navigationProvider);

    return Scaffold(
      body: SafeArea(child: _screens[currentIndex]),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        onTap: (index) => ref.read(navigationProvider.notifier).setTab(index),
        selectedItemColor: const Color(0xFFDF7A5F),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.pets), label: 'Mascotas'),
          BottomNavigationBarItem(icon: Icon(Icons.restaurant), label: 'Alimento'),
          BottomNavigationBarItem(icon: Icon(Icons.health_and_safety), label: 'Salud'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Social'),
        ],
      ),
    );
  }
}
