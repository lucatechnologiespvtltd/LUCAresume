import '../../../../repositories/subscription_repository.dart';
import '../../domain/entities/subscription.dart';
import '../../domain/repositories/subscription_repository.dart';

class FirestoreSubscriptionRepository implements SubscriptionRepositoryContract {
  FirestoreSubscriptionRepository(this._repository);

  final SubscriptionRepository _repository;

  @override
  Stream<SubscriptionModel> watchSubscription() => _repository.watch();
}
