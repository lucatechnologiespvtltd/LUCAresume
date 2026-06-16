import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../domain/entities/subscription.dart';
import '../../domain/repositories/subscription_repository.dart';

class SubscriptionProvider extends ChangeNotifier {
  SubscriptionProvider(this._repository);

  final SubscriptionRepositoryContract _repository;
  StreamSubscription<SubscriptionModel>? _subscription;

  SubscriptionModel subscription = SubscriptionModel.free();
  String? error;

  bool get isPremium => subscription.isPremium;

  void watch() {
    _subscription?.cancel();
    _subscription = _repository.watchSubscription().listen(
      (value) {
        subscription = value;
        error = null;
        notifyListeners();
      },
      onError: (Object value) {
        error = value.toString();
        notifyListeners();
      },
    );
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
