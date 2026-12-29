import 'package:trekmitra/models/user_model.dart';

// Auth ko contract. Pachi Express API banepachi yesko naya class banaune,
// ViewModel ra page haru change garnu pardaina.
abstract class AuthRepository {
  Future<void> signUp({
    required String fullName,
    required String email,
    required String password,
  });

  // Email ra password milyo bhane user, natra null
  // remember true bhaye app feri khulda login rahancha
  Future<UserModel?> login(
    String email,
    String password, {
    bool remember = false,
  });

  // "Remember me" garera login bhako user, natra null
  Future<UserModel?> currentUser();

  Future<void> logout();
}
