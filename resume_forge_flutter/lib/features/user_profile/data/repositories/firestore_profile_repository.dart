import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../models/user_model.dart';
import '../../domain/repositories/profile_repository.dart';

class FirestoreProfileRepository implements ProfileRepository {
  FirestoreProfileRepository({
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  DocumentReference<Map<String, dynamic>> get _document {
    final user = _auth.currentUser;
    if (user == null) throw StateError('A signed-in user is required.');
    return _firestore.collection(AppConstants.usersCollection).doc(user.uid);
  }

  @override
  Stream<UserModel?> watchProfile() => _document.snapshots().map((snapshot) {
        final data = snapshot.data();
        if (data == null) return null;
        return UserModel(
          id: snapshot.id,
          email: data['email'] as String? ?? '',
          displayName: data['displayName'] as String?,
          photoUrl: data['photoUrl'] as String?,
        );
      });

  @override
  Future<void> updateProfile(UserModel profile) {
    return _document.set(profile.toMap(), SetOptions(merge: true));
  }
}
