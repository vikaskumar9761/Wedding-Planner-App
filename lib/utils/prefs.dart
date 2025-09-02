// import 'package:shared_preferences/shared_preferences.dart';
//
// class Prefs {
//   static Future<void> saveUser(String email, String password) async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString('email', email);
//     await prefs.setString('password', password);
//     await prefs.setBool('isLoggedIn', true); // ✅ login state save
//   }
//
//   static Future<Map<String, dynamic>> getUser() async {
//     final prefs = await SharedPreferences.getInstance();
//     return {
//       'email': prefs.getString('email'),
//       'password': prefs.getString('password'),
//       'isLoggedIn': prefs.getBool('isLoggedIn') ?? false,
//     };
//   }
//
//   static Future<void> logout() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setBool('isLoggedIn', false);
//   }
// }

import 'package:shared_preferences/shared_preferences.dart';

class Prefs {
  static Future<void> saveUser(String email, String password) async {
    final p = await SharedPreferences.getInstance();
    await p.setString('email', email);
    await p.setString('password', password);
    await p.setBool('isLoggedIn', true);
  }

  static Future<Map<String, dynamic>> getUser() async {
    final p = await SharedPreferences.getInstance();
    return {
      'email': p.getString('email'),
      'password': p.getString('password'),
      'isLoggedIn': p.getBool('isLoggedIn') ?? false,
    };
  }

  static Future<void> logout() async {
    final p = await SharedPreferences.getInstance();
    await p.setBool('isLoggedIn', false);
  }
}

