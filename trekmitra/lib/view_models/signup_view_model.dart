import 'package:flutter/foundation.dart';
import 'package:trekmitra/repositories/auth_repository.dart';
import 'package:trekmitra/repositories/local_auth_repository.dart';

// Signup page ko state ra logic
class SignupViewModel extends ChangeNotifier {
  SignupViewModel({AuthRepository? repository})
    : _repository = repository ?? LocalAuthRepository();

  final AuthRepository _repository;

  // Chaneko security question
  String? selectedQuestion;
  bool isLoading = false;

  void selectQuestion(String? value) {
    selectedQuestion = value;
    notifyListeners();
  }

  Future<void> signUp({
    required String fullName,
    required String email,
    required String password,
    required String securityAnswer,
  }) async {
    isLoading = true;
    notifyListeners();
    try {
      await _repository.signUp(
        fullName: fullName,
        email: email,
        password: password,
        securityQuestion: selectedQuestion!,
        securityAnswer: securityAnswer,
      );
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
