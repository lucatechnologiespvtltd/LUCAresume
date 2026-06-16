import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../../models/user_model.dart';
import '../../domain/repositories/profile_repository.dart';

class ProfileProvider extends ChangeNotifier {
  ProfileProvider(this._repository);

  final ProfileRepository _repository;
  StreamSubscription<UserModel?>? _subscription;

  UserModel? profile;
  bool isLoading = false;
  String? error;

  void watch() {
    isLoading = true;
    notifyListeners();
    _subscription?.cancel();
    _subscription = _repository.watchProfile().listen(
      (value) {
        profile = value;
        isLoading = false;
        error = null;
        notifyListeners();
      },
      onError: (Object value) {
        error = value.toString();
        isLoading = false;
        notifyListeners();
      },
    );
  }

  Future<void> update(UserModel value) => _repository.updateProfile(value);

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
