import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:trekmitra/models/user_model.dart';
import 'package:trekmitra/repositories/auth_repository.dart';

// Phone bhitra user save / read garne (ahile ko lagi yo nai backend ho)
class LocalAuthRepository implements AuthRepository {
  static const String _userKey = "local_user";
  static const String _rememberKey = "remember_me";

  // Naya signup le purano profile replace garcha
  @override
  Future<void> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final user = UserModel.create(
      fullName: fullName,
      email: email,
      password: password,
    );
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, jsonEncode(user.toMap()));
    await prefs.remove(_rememberKey);
  }

  @override
  Future<UserModel?> login(
    String email,
    String password, {
    bool remember = false,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final user = _read(prefs);
    if (user == null) return null;
    if (user.email != email.trim().toLowerCase()) return null;
    if (!user.checkPassword(password)) return null;
    await prefs.setBool(_rememberKey, remember);
    return user;
  }

  @override
  Future<UserModel?> currentUser() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_rememberKey) == true ? _read(prefs) : null;
  }

  @override
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_rememberKey);
  }

  UserModel? _read(SharedPreferences prefs) {
    final data = prefs.getString(_userKey);
    if (data == null) return null;
    return UserModel.fromMap(jsonDecode(data) as Map<String, dynamic>);
  }
}
