import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/resume_model.dart';

class ResumeRepository {
  ResumeRepository({
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _resumes {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      throw StateError('A signed-in user is required to access resumes.');
    }
    return _firestore.collection('users').doc(uid).collection('resumes');
  }

  Stream<List<ResumeModel>> watchResumes() {
    return _resumes
        .orderBy('updatedAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ResumeModel.fromMap(doc.id, doc.data()))
            .toList());
  }

  Future<ResumeModel> save(ResumeModel resume) async {
    final data = {
      ...resume.toMap(),
      'updatedAt': FieldValue.serverTimestamp(),
    };
    if (resume.id.isEmpty) {
      final doc = await _resumes.add({
        ...data,
        'createdAt': FieldValue.serverTimestamp(),
      });
      return resume.copyWith(id: doc.id);
    }
    await _resumes.doc(resume.id).set(data, SetOptions(merge: true));
    return resume;
  }

  Future<void> delete(String resumeId) => _resumes.doc(resumeId).delete();
}
