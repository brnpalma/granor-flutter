import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        return web;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCZD0UT-1BSboulpZUOQikZFakRGgPBnFQ',
    authDomain: 'granor-financas.firebaseapp.com',
    projectId: 'granor-financas',
    storageBucket: 'granor-financas.firebasestorage.app',
    messagingSenderId: '321962799532',
    appId: '1:321962799532:web:9f4fcd61d62c6df7848a09',
    measurementId: 'G-QWBLRJS6KT',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCZD0UT-1BSboulpZUOQikZFakRGgPBnFQ',
    authDomain: 'granor-financas.firebaseapp.com',
    projectId: 'granor-financas',
    storageBucket: 'granor-financas.firebasestorage.app',
    messagingSenderId: '321962799532',
    appId: '1:321962799532:web:9f4fcd61d62c6df7848a09',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCZD0UT-1BSboulpZUOQikZFakRGgPBnFQ',
    authDomain: 'granor-financas.firebaseapp.com',
    projectId: 'granor-financas',
    storageBucket: 'granor-financas.firebasestorage.app',
    messagingSenderId: '321962799532',
    appId: '1:321962799532:web:9f4fcd61d62c6df7848a09',
  );
}
