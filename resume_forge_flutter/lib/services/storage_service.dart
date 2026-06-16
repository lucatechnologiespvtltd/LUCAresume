import 'dart:typed_data';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

class StorageService {
  StorageService({
    FirebaseAuth? auth,
    FirebaseStorage? storage,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _storage = storage ?? FirebaseStorage.instance;

  final FirebaseAuth _auth;
  final FirebaseStorage _storage;

  Reference _userFile(String relativePath) {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      throw StateError('A signed-in user is required to access files.');
    }
    return _storage.ref('users/$uid/$relativePath');
  }

  Future<String> uploadResumeFile(String fileName, Uint8List bytes) async {
    final ref = _userFile('resumes/$fileName');
    await ref.putData(bytes);
    return ref.getDownloadURL();
  }

  Future<void> deleteResumeFile(String fileName) {
    return _userFile('resumes/$fileName').delete();
  }
}
