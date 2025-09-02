import 'package:flutter/material.dart';
import 'theme.dart';
import 'utils/prefs.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const WeddingPlannerApp());
}

class WeddingPlannerApp extends StatelessWidget {
  const WeddingPlannerApp({super.key});

  Future<Widget> _decideStartScreen() async {
    final user = await Prefs.getUser();
    if (user['isLoggedIn'] == true) return const HomeScreen();
    return const LoginScreen();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wedding Planner',
      debugShowCheckedModeBanner: false,
      theme: weddingTheme,
      home: FutureBuilder<Widget>(
        future: _decideStartScreen(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Scaffold(body: Center(child: CircularProgressIndicator()));
          }
          return snap.data ?? const LoginScreen();
        },
      ),
    );
  }
}
