import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    throw UnsupportedError(
      'Firebase has only been configured for the Web platform.',
    );
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAN13RGv63NkelwueSjxrpVUDUWMRVxTUI',
    appId: '1:340424671327:web:2194e143e1b04ce8581bea',
    messagingSenderId: '340424671327',
    projectId: 'inft425-chat-yeboah-daniel',
    authDomain: 'inft425-chat-yeboah-daniel.firebaseapp.com',
    storageBucket: 'inft425-chat-yeboah-daniel.firebasestorage.app',
  );
}
