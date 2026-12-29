import 'package:flutter/foundation.dart';
import 'package:trekmitra/models/user_model.dart';
import 'package:trekmitra/repositories/auth_repository.dart';
import 'package:trekmitra/repositories/local_auth_repository.dart';

// Login page ko state ra logic
class LoginViewModel extends ChangeNotifier {
  LoginViewModel({AuthRepository? repository})
    : _repository = repository ?? LocalAuthRepository();

  final AuthRepository _repository;

  bool rememberMe = false;
  bool isLoading = false;

  void setRememberMe(bool value) {
    rememberMe = value;
    notifyListeners();
  }

  Future<UserModel?> login(String email, String password) async {
    isLoading = true;
    notifyListeners();
    try {
      return await _repository.login(email, password, remember: rememberMe);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
