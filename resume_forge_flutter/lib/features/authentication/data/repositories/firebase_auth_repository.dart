import '../../../../models/user_model.dart';
import '../../../../services/auth_service.dart';
import '../../domain/repositories/auth_repository.dart';

class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository(this._service);

  final AuthService _service;

  @override
  Stream<UserModel?> watchUser() => _service.userStream.map(
        (user) => user == null ? null : UserModel.fromFirebase(user),
      );

  @override
  Future<void> login(String email, String password) =>
      _service.login(email, password);

  @override
  Future<void> logout() => _service.logout();

  @override
  Future<void> register(String email, String password) =>
      _service.register(email, password);

  @override
  Future<void> resetPassword(String email) => _service.resetPassword(email);

  @override
  Future<void> signInWithGoogle() async {
    await _service.signInWithGoogle();
  }
}
