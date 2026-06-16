import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../core/constants/app_constants.dart';

class FirestoreService {
  FirestoreService({
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  String get currentUid {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      throw StateError('A signed-in user is required.');
    }
    return uid;
  }

  DocumentReference<Map<String, dynamic>> get currentUserDocument {
    return _firestore.collection(AppConstants.usersCollection).doc(currentUid);
  }

  CollectionReference<Map<String, dynamic>> userCollection(String collection) {
    return currentUserDocument.collection(collection);
  }

  Future<void> setUserProfile(Map<String, dynamic> data) {
    return currentUserDocument.set(
      {
        ...data,
        'updatedAt': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );
  }

  Stream<DocumentSnapshot<Map<String, dynamic>>> watchUserProfile() {
    return currentUserDocument.snapshots();
  }

  Future<DocumentReference<Map<String, dynamic>>> addUserDocument(
    String collection,
    Map<String, dynamic> data,
  ) {
    return userCollection(collection).add({
      ...data,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> setUserDocument(
    String collection,
    String documentId,
    Map<String, dynamic> data,
  ) {
    return userCollection(collection).doc(documentId).set(
      {
        ...data,
        'updatedAt': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> watchUserCollection(
    String collection, {
    String orderBy = 'updatedAt',
    bool descending = true,
  }) {
    return userCollection(collection)
        .orderBy(orderBy, descending: descending)
        .snapshots();
  }

  Future<void> deleteUserDocument(String collection, String documentId) {
    return userCollection(collection).doc(documentId).delete();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> watchActiveTemplates() {
    return _firestore
        .collection(AppConstants.templatesCollection)
        .where('active', isEqualTo: true)
        .snapshots();
  }
}
