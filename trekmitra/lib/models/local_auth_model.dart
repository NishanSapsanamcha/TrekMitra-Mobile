import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:trekmitra/models/user_model.dart';

// Phone bhitra user save / read garne (backend chaina)
class LocalAuthModel {
  static const String _userKey = "local_user";

  // User save garne (naya signup le purano profile replace garcha)
  static Future<void> saveUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, jsonEncode(user.toMap()));
  }

  // Save gareko user lyaune, chaina bhane null
  static Future<UserModel?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_userKey);
    if (data == null) return null;
    return UserModel.fromMap(jsonDecode(data) as Map<String, dynamic>);
  }

  // Email anusar user khojne
  static Future<UserModel?> findByEmail(String email) async {
    final user = await getUser();
    if (user == null) return null;
    if (user.email != email.trim().toLowerCase()) return null;
    return user;
  }

  // Email ra password milyo bhane user, natra null
  static Future<UserModel?> login(String email, String password) async {
    final user = await findByEmail(email);
    if (user == null) return null;
    if (!user.checkPassword(password)) return null;
    return user;
  }
}
