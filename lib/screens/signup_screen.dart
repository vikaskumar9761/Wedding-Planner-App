import 'package:flutter/material.dart';
import '../utils/prefs.dart';
import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  // Controllers for email & password textfields
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final repasswordController = TextEditingController();

  bool _obscurePassword = true;    // 👁️ hide/show password
  bool _obscureRePassword = true;  // 👁️ hide/show confirm password

  // Signup method

  void _signup() async {
    final email = emailController.text.trim();        // get email input
    final pass = passwordController.text.trim();      // get password input
    final repass = repasswordController.text.trim();  // get confirm password input ✅

    // Validation: check empty fields
    if (email.isEmpty || pass.isEmpty || repass.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }

    // Validation: check password match
    if (repass != pass) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Passwords do not match')),
      );
      return;
    }

    // Save user credentials locally using Prefs
    await Prefs.saveUser(email, pass);

    if (!mounted) return; // avoid calling context if widget is disposed

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Signup successful! Please login.')),
    );

    // Navigate to LoginScreen with fade transition
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const LoginScreen(),
        transitionsBuilder: (_, a, __, child) =>
            FadeTransition(opacity: a, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea( // ensures UI stays inside safe area (notch, status bar)
        child: SingleChildScrollView( // allows scrolling if content overflows
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 30),

              // Signup GIF image
              Image.asset('assets/images/sign_up.gif',height: 200,),

              const SizedBox(height: 18),

              // Title text
              Text(
                'Create Account ✨',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.pink.shade400,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 50),

              // Email input field
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
              ),

              const SizedBox(height: 20),

              // Password input field

              // Password input field with toggle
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

              const SizedBox(height: 20),

              // Re-Password input field with toggle
              TextField(
                controller: repasswordController,
                obscureText: _obscureRePassword,
                decoration: InputDecoration(
                  labelText: 'Re-Password',
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureRePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscureRePassword = !_obscureRePassword;
                      });
                    },
                  ),
                ),
              ),

              const SizedBox(height: 22),

              // Sign Up button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _signup,
                  child: const Text('Sign Up'),
                ),
              ),

              // Back to login button
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Back to Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
