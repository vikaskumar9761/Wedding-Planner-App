import 'package:shared_preferences/shared_preferences.dart';

/// 🔐 Prefs: Helper class for saving & retrieving user login data locally
/// using SharedPreferences (persistent storage).
class Prefs {
  /// 💾 Save user credentials + login state
  static Future<void> saveUser(String email, String password) async {
    final p = await SharedPreferences.getInstance();

    // Store email & password in local storage
    await p.setString('email', email);
    await p.setString('password', password);

    // Mark user as logged in
    await p.setBool('isLoggedIn', true);
  }

  /// 📂 Get saved user details
  /// Returns a Map: {email, password, isLoggedIn}
  static Future<Map<String, dynamic>> getUser() async {
    final p = await SharedPreferences.getInstance();

    return {
      'email': p.getString('email'),
      'password': p.getString('password'),
      'isLoggedIn': p.getBool('isLoggedIn') ?? false, // default false
    };
  }

  /// 🚪 Logout user (set login state to false)
  static Future<void> logout() async {
    final p = await SharedPreferences.getInstance();

    // Reset only login flag, keep email/password for next login attempt
    await p.setBool('isLoggedIn', false);
  }
}
