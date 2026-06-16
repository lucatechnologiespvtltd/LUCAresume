import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/subscription_model.dart';

class SubscriptionRepository {
  SubscriptionRepository({
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  DocumentReference<Map<String, dynamic>> get _subscription {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      throw StateError('A signed-in user is required to access subscriptions.');
    }
    return _firestore
        .collection('users')
        .doc(uid)
        .collection('subscription')
        .doc('current');
  }

  Stream<SubscriptionModel> watch() {
    return _subscription.snapshots().map((doc) =>
        doc.exists ? SubscriptionModel.fromMap(doc.data()!) : SubscriptionModel.free());
  }
}
