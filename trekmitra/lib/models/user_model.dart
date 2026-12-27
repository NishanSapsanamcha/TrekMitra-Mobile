import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

// Security question ko list
const List<String> securityQuestions = [
  "What was the name of your first school?",
  "In which town were you born?",
  "What is your favourite mountain?",
  "What was the name of your first pet?",
];

// User ko data ra business logic
class UserModel {
  final String fullName;
  final String email;
  final String salt; // hash lai unique banaune random text
  final String passwordHash; // password kahile pani plain text ma save hudaina
  final String securityQuestion;
  final String securityAnswerHash;

  UserModel({
    required this.fullName,
    required this.email,
    required this.salt,
    required this.passwordHash,
    required this.securityQuestion,
    required this.securityAnswerHash,
  });

  // Naya user banauda password ra answer hash garne
  factory UserModel.create({
    required String fullName,
    required String email,
    required String password,
    required String securityQuestion,
    required String securityAnswer,
  }) {
    final salt = generateSalt();
    return UserModel(
      fullName: fullName.trim(),
      email: email.trim().toLowerCase(),
      salt: salt,
      passwordHash: hashText(password, salt),
      securityQuestion: securityQuestion,
      securityAnswerHash: hashText(normalizeAnswer(securityAnswer), salt),
    );
  }

  // Password milcha ki check garne
  bool checkPassword(String password) {
    return hashText(password, salt) == passwordHash;
  }

  // Security answer milcha ki check garne
  bool checkAnswer(String answer) {
    return hashText(normalizeAnswer(answer), salt) == securityAnswerHash;
  }

  // Password reset garda naya password ko hash sanga naya user
  UserModel copyWithPassword(String newPassword) {
    return UserModel(
      fullName: fullName,
      email: email,
      salt: salt,
      passwordHash: hashText(newPassword, salt),
      securityQuestion: securityQuestion,
      securityAnswerHash: securityAnswerHash,
    );
  }

  // Phone ma save garna Map ma badalne
  Map<String, dynamic> toMap() {
    return {
      "fullName": fullName,
      "email": email,
      "salt": salt,
      "passwordHash": passwordHash,
      "securityQuestion": securityQuestion,
      "securityAnswerHash": securityAnswerHash,
    };
  }

  // Save gareko Map bata feri UserModel banaune
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      fullName: map["fullName"] as String,
      email: map["email"] as String,
      salt: map["salt"] as String,
      passwordHash: map["passwordHash"] as String,
      securityQuestion: map["securityQuestion"] as String,
      securityAnswerHash: map["securityAnswerHash"] as String,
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

  // "Pokhara " ra "pokhara" lai eutai answer manne
  static String normalizeAnswer(String answer) {
    return answer.trim().toLowerCase();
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

  static String? validateSecurityAnswer(String? value) {
    final error = validateRequired(value, "your answer");
    if (error != null) return error;
    if (value!.trim().length < 2) return "Answer is too short";
    return null;
  }
}
