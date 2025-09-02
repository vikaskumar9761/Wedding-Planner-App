import 'package:flutter/material.dart';
import '../utils/prefs.dart';
import 'signup_screen.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadSavedCredentials();
  }

  void _loadSavedCredentials() async {
    final saved = await Prefs.getUser();
    if (saved['email'] != null) emailController.text = saved['email'];
    if (saved['password'] != null) passwordController.text = saved['password'];
    setState(() {});
  }

  void _login() async {
    final saved = await Prefs.getUser();
    if (saved['email'] == emailController.text.trim() &&
        saved['password'] == passwordController.text.trim() &&
        emailController.text.isNotEmpty &&
        passwordController.text.isNotEmpty) {
      await Prefs.saveUser(emailController.text.trim(), passwordController.text.trim());
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const HomeScreen(),
          transitionsBuilder: (_, a, __, child) => FadeTransition(opacity: a, child: child),
        ),
      );
    } else {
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
              Image.asset('assets/images/login.gif', ),
              const SizedBox(height: 18),
              Text('Welcome Back 💍',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.pink.shade400,
                    fontWeight: FontWeight.bold,
                  )),
              const SizedBox(height: 22),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  prefixIcon: Icon(Icons.lock_outline),
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(onPressed: _login, child: const Text('Login')),
              ),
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
