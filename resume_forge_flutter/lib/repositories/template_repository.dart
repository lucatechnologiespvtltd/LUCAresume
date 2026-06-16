import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/template_model.dart';

class TemplateRepository {
  TemplateRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  Stream<List<TemplateModel>> watchActiveTemplates() {
    return _firestore
        .collection('templates')
        .where('active', isEqualTo: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => TemplateModel.fromMap(doc.id, doc.data()))
            .toList());
  }
}
