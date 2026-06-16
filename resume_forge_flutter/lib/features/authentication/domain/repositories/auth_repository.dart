import '../../../../models/user_model.dart';

abstract interface class AuthRepository {
  Stream<UserModel?> watchUser();
  Future<void> login(String email, String password);
  Future<void> register(String email, String password);
  Future<void> signInWithGoogle();
  Future<void> resetPassword(String email);
  Future<void> logout();
}
