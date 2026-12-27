import 'package:trekmitra/models/user_model.dart';

// Auth ko contract. Pachi Express API banepachi yesko naya class banaune,
// ViewModel ra page haru change garnu pardaina.
abstract class AuthRepository {
  Future<void> signUp({
    required String fullName,
    required String email,
    required String password,
    required String securityQuestion,
    required String securityAnswer,
  });

  // Email ra password milyo bhane user, natra null
  Future<UserModel?> login(String email, String password);
}
