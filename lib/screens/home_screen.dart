import 'package:flutter/material.dart';
import 'checklist_screen.dart';
import 'venue_screen.dart';
import '../utils/prefs.dart';
import 'login_screen.dart';

/// 🏠 Main Home Screen (after login)
/// Contains bottom navigation for Checklist & Venues
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Track which tab is selected (0 = Checklist, 1 = Venues)
  int _index = 0;

  // Screens to display based on bottom navigation index
  final _screens = const [
    ChecklistScreen(),
    VenueScreen(),
  ];

  /// 🔓 Logout function
  /// Clears user data from Prefs and redirects to LoginScreen
  Future<void> _logout() async {
    await Prefs.logout(); // remove saved user info
    if (!mounted) return;

    // Push LoginScreen and remove all previous routes
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🔹 App Bar
      appBar: AppBar(
        title: const Text('Wedding Planner'),
        actions: [
          // Logout button (top-right corner)
          IconButton(
            onPressed: _logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),

      // 🔹 Body
      // Smoothly switches between ChecklistScreen & VenueScreen
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250), // animation speed
        child: _screens[_index], // show screen based on tab index
      ),

      // 🔹 Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index, // highlight selected tab
        onTap: (i) => setState(() => _index = i), // change tab on tap
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.checklist_outlined),
            label: 'Checklist',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_city),
            label: 'Venues',
          ),
        ],
      ),
    );
  }
}
