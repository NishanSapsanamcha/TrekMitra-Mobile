import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

// User ko data ra business logic
class UserModel {
  final String fullName;
  final String email;
  final String salt; // hash lai unique banaune random text
  final String passwordHash; // password kahile pani plain text ma save hudaina

  UserModel({
    required this.fullName,
    required this.email,
    required this.salt,
    required this.passwordHash,
  });

  // Naya user banauda password hash garne
  factory UserModel.create({
    required String fullName,
    required String email,
    required String password,
  }) {
    final salt = generateSalt();
    return UserModel(
      fullName: fullName.trim(),
      email: email.trim().toLowerCase(),
      salt: salt,
      passwordHash: hashText(password, salt),
    );
  }

  // Password milcha ki check garne
  bool checkPassword(String password) {
    return hashText(password, salt) == passwordHash;
  }

  // Phone ma save garna Map ma badalne
  Map<String, dynamic> toMap() {
    return {
      "fullName": fullName,
      "email": email,
      "salt": salt,
      "passwordHash": passwordHash,
    };
  }

  // Save gareko Map bata feri UserModel banaune
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      fullName: map["fullName"] as String,
      email: map["email"] as String,
      salt: map["salt"] as String,
      passwordHash: map["passwordHash"] as String,
    );
  }

  // Random salt banaune
  static String generateSalt() {
    final random = Random.secure();
    final bytes = List<int>.generate(16, (_) => random.nextInt(256));
    return base64Url.encode(bytes);
  }

  // SHA-256 hash (salt + text)
  static String hashText(String text, String salt) {
    return sha256.convert(utf8.encode("$salt$text")).toString();
  }

  // ---------- Validation ----------

  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter $fieldName";
    }
    return null;
  }

  static String? validateFullName(String? value) {
    final error = validateRequired(value, "full name");
    if (error != null) return error;
    if (value!.trim().length < 3) return "Name must be at least 3 characters";
    return null;
  }

  static String? validateEmail(String? value) {
    final error = validateRequired(value, "email");
    if (error != null) return error;
    final emailRegex = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');
    if (!emailRegex.hasMatch(value!.trim())) {
      return "Please enter a valid email";
    }
    return null;
  }

  static String? validatePassword(String? value) {
    final error = validateRequired(value, "password");
    if (error != null) return error;
    if (value!.length < 8) return "Password must be at least 8 characters";
    return null;
  }

  static String? validateConfirmPassword(String? value, String password) {
    final error = validateRequired(value, "confirm password");
    if (error != null) return error;
    if (value != password) return "Passwords do not match";
    return null;
  }
}
