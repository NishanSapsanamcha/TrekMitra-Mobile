import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:trekmitra/models/user_model.dart';
import 'package:trekmitra/repositories/auth_repository.dart';

// Phone bhitra user save / read garne (ahile ko lagi yo nai backend ho)
class LocalAuthRepository implements AuthRepository {
  static const String _userKey = "local_user";

  // Naya signup le purano profile replace garcha
  @override
  Future<void> signUp({
    required String fullName,
    required String email,
    required String password,
    required String securityQuestion,
    required String securityAnswer,
  }) async {
    final user = UserModel.create(
      fullName: fullName,
      email: email,
      password: password,
      securityQuestion: securityQuestion,
      securityAnswer: securityAnswer,
    );
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, jsonEncode(user.toMap()));
  }

  @override
  Future<UserModel?> login(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_userKey);
    if (data == null) return null;

    final user = UserModel.fromMap(jsonDecode(data) as Map<String, dynamic>);
    if (user.email != email.trim().toLowerCase()) return null;
    if (!user.checkPassword(password)) return null;
    return user;
  }
}
