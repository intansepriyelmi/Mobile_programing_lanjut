import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCTyXwwOE-WIk38Ku4fncDALVL2tjOfcp8',
    appId: '1:272705105238:web:e59fe9f4fb2c7b71dfbaf7', // Prediksi ID
    messagingSenderId: '272705105238',
    projectId: 'appanote-1749c',
    authDomain: 'appanote-1749c.firebaseapp.com',
    storageBucket: 'appanote-1749c.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCTyXwwOE-WIk38Ku4fncDALVL2tjOfcp8',
    appId: '1:272705105238:android:e59fe9f4fb2c7b71dfbaf7',
    messagingSenderId: '272705105238',
    projectId: 'appanote-1749c',
    storageBucket: 'appanote-1749c.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCTyXwwOE-WIk38Ku4fncDALVL2tjOfcp8',
    appId: '1:272705105238:ios:e59fe9f4fb2c7b71dfbaf7',
    messagingSenderId: '272705105238',
    projectId: 'appanote-1749c',
    storageBucket: 'appanote-1749c.firebasestorage.app',
    iosBundleId: 'appnote12.com',
  );
}
