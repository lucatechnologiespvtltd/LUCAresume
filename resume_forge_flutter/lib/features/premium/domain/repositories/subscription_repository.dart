import '../entities/subscription.dart';

abstract interface class SubscriptionRepositoryContract {
  Stream<SubscriptionModel> watchSubscription();
}
