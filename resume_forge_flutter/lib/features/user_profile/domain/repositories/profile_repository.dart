import '../../../../models/user_model.dart';

abstract interface class ProfileRepository {
  Stream<UserModel?> watchProfile();
  Future<void> updateProfile(UserModel profile);
}
