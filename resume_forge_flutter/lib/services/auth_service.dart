import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'firebase_config.dart';

class LocalUser {
  final String uid;
  final String email;
  final String? displayName;
  final String? photoUrl;

  LocalUser({
    required this.uid,
    required this.email,
    this.displayName,
    this.photoUrl,
  });
}

class AuthService {
  final StreamController<dynamic> _userController =
      StreamController<dynamic>.broadcast();
  final Map<String, String> _localAccounts = {};
  late final FirebaseAuth _auth;
  late final FirebaseFirestore _firestore;
  late final GoogleSignIn _googleSignIn;
  dynamic _currentUser;

  AuthService() {
    _auth = FirebaseAuth.instance;
    _firestore = FirebaseFirestore.instance;
    _googleSignIn = GoogleSignIn();

    if (firebaseAvailable) {
      _auth.authStateChanges().listen((User? user) {
        _currentUser = user;
        _userController.add(user);
      }, onError: (error) {
        debugPrint('Firebase auth state error: $error');
        _userController.add(null);
      });
    } else {
      _userController.add(null);
    }
  }

  Stream<dynamic> get userStream => _userController.stream;

  Future<void> login(String email, String password) async {
    if (firebaseAvailable) {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return;
    }

    if (_localAccounts[email] == password) {
      _currentUser = LocalUser(
          uid: email, email: email, displayName: 'Local User', photoUrl: null);
      _userController.add(_currentUser);
      return;
    }

    throw Exception('Invalid credentials.');
  }

  Future<void> register(String email, String password) async {
    if (firebaseAvailable) {
      final credential = await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      await _ensureUserProfile(credential.user);
      return;
    }

    if (_localAccounts.containsKey(email)) {
      throw Exception('Account already exists.');
    }

    _localAccounts[email] = password;
    _currentUser = LocalUser(
        uid: email, email: email, displayName: 'Local User', photoUrl: null);
    _userController.add(_currentUser);
  }

  Future<void> logout() async {
    if (firebaseAvailable) {
      await _googleSignIn.signOut();
      await _auth.signOut();
      return;
    }
    _currentUser = null;
    _userController.add(null);
  }

  Future<void> resetPassword(String email) async {
    if (firebaseAvailable) {
      await _auth.sendPasswordResetEmail(email: email);
      return;
    }
    if (!_localAccounts.containsKey(email)) {
      throw Exception('Account not found.');
    }
  }

  Future<bool> signInWithGoogle() async {
    if (firebaseAvailable) {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return false;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      await _ensureUserProfile(userCredential.user);
      return true;
    }

    _currentUser = LocalUser(
      uid: 'google_user',
      email: 'google.user@example.com',
      displayName: 'Google User',
      photoUrl: null,
    );
    _userController.add(_currentUser);
    return true;
  }

  Future<void> _ensureUserProfile(User? user) async {
    if (user == null) return;
    await _firestore.collection('users').doc(user.uid).set({
      'email': user.email,
      'displayName': user.displayName,
      'photoUrl': user.photoURL,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }
}
