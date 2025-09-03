import 'package:flutter/material.dart';
import '../utils/prefs.dart';       // Local storage helper (save/get user data)
import 'signup_screen.dart';       // Signup screen import
import 'home_screen.dart';         // Home screen import

/// 🟣 Login Screen
/// User can login using saved email & password
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Text controllers for form fields
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool _obscurePassword = true;    // 👁️ hide/show password


  @override
  void initState() {
    super.initState();
    _loadSavedCredentials(); // Auto-fill saved login if available
  }

  /// 🔐 Load saved email & password (if any) from Prefs
  void _loadSavedCredentials() async {
    final saved = await Prefs.getUser();
    if (saved['email'] != null) emailController.text = saved['email'];
    if (saved['password'] != null) passwordController.text = saved['password'];
    setState(() {}); // Refresh UI after loading
  }

  /// 🔑 Login function
  /// Checks if entered email & password match saved credentials
  void _login() async {
    final saved = await Prefs.getUser();

    if (saved['email'] == emailController.text.trim() &&
        saved['password'] == passwordController.text.trim() &&
        emailController.text.isNotEmpty &&
        passwordController.text.isNotEmpty) {
      // ✅ Save user again (mark logged in)
      await Prefs.saveUser(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      // ✅ Navigate to HomeScreen with fade animation
      Navigator.pushAndRemoveUntil(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const HomeScreen(),
          transitionsBuilder: (_, a, __, child) =>
              FadeTransition(opacity: a, child: child),
        ),
            (route) => false,
      );

    } else {
      // ❌ Show error if credentials don't match
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid credentials')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 30),

              // 🖼️ Top Login GIF
              Image.asset('assets/images/login.gif',height: 200,),
              const SizedBox(height: 18),

              // 👋 Welcome Text
              Text(
                'Welcome Back 💍',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.pink.shade400,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 50),

              // 📧 Email Field
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
              ),

              const SizedBox(height: 30),

              // 🔒 Password Field
              TextField(
                controller: passwordController,
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  labelText: 'Password',
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                ),
              ),


              const SizedBox(height: 22),

              // 🚀 Login Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _login,
                  child: const Text('Login'),
                ),
              ),

              // 📝 Sign Up Button (for new users)
              TextButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SignupScreen()),
                ),
                child: const Text('No account? Sign Up'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
