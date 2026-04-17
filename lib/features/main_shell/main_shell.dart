import 'package:flutter/material.dart';
import '../../shared/widgets/bottom_nav_bar.dart';
import '../home/home_screen.dart';
import '../search/search_screen.dart';

/// Root shell that holds all main tabs via IndexedStack.
/// Preserves widget state across tab switches.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  // All main tab screens (IndexedStack keeps state alive)
  static const List<Widget> _screens = [
    HomeScreen(),
    SearchScreen(),
    _PlaceholderScreen(icon: Icons.favorite_rounded, label: 'المفضلة'),
    _PlaceholderScreen(icon: Icons.chat_bubble_rounded, label: 'الرسائل'),
    _PlaceholderScreen(icon: Icons.person_rounded, label: 'حسابي'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}

/// Lightweight placeholder for unimplemented tabs.
class _PlaceholderScreen extends StatelessWidget {
  const _PlaceholderScreen({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: const Color(0xFF1A56DB)),
            const SizedBox(height: 12),
            Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
