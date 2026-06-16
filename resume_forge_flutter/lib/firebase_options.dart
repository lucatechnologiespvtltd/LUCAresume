import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

class DefaultFirebaseOptions {
  const DefaultFirebaseOptions._();

  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;

      default:
        throw UnsupportedError(
          'Firebase options are not configured for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDbNBy1wQDyqS0IpdDPndXEakrOKN9C5eU',
    appId: '1:518432682268:web:67238323852e6585600ad9',
    messagingSenderId: '518432682268',
    projectId: 'resumeluca',
    authDomain: 'resumeluca.firebaseapp.com',
    storageBucket: 'resumeluca.firebasestorage.app',
    measurementId: 'G-3J7S0ZF38Z',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDf_LmY62I19vtPEirXB0wA2iSpGpw2t3c',
    appId: '1:518432682268:android:8d26bbef80e334d0600ad9',
    messagingSenderId: '518432682268',
    projectId: 'resumeluca',
    storageBucket: 'resumeluca.firebasestorage.app',
  );
}
