import 'package:flutter/material.dart';
import 'theme.dart'; // contains weddingTheme & weddingDarkTheme
import 'utils/prefs.dart'; // for user preferences (login info, theme, etc.)
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const WeddingPlannerApp());
}

/// Main App Widget
class WeddingPlannerApp extends StatelessWidget {
  const WeddingPlannerApp({super.key});

  /// Decides whether to show Login or Home screen
  Future<Widget> _decideStartScreen() async {
    final user = await Prefs.getUser(); // load saved user data
    if (user['isLoggedIn'] == true) {
      return const HomeScreen(); // If logged in → go to Home
    }
    return const LoginScreen(); // Else → go to Login
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wedding Planner',
      debugShowCheckedModeBanner: false,

      //  Apply custom Wedding Theme
      theme: weddingTheme, // Light mode
      darkTheme: weddingDarkTheme, // Dark mode
      themeMode: ThemeMode.system,
      //  System decides: Light/Dark theme based on phone setting
      // (you can later change this to ThemeMode.light or ThemeMode.dark manually)

      //  Decide start screen asynchronously
      home: FutureBuilder<Widget>(
        future: _decideStartScreen(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            // Show loading spinner while checking user status
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          // If data exists → use it, else show Login
          return snap.data ?? const LoginScreen();
        },
      ),
    );
  }
}
