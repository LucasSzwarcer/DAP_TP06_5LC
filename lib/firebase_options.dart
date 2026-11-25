import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }

    throw UnsupportedError(
      'Esta plataforma todavía no está configurada.',
    );
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyB_8OErszYyb-106YrONHJALei9NdzyBE8',
    authDomain: 'seleccionargentina-d5dde.firebaseapp.com',
    projectId: 'seleccionargentina-d5dde',
    storageBucket: 'seleccionargentina-d5dde.firebasestorage.app',
    messagingSenderId: '1074754724335',
    appId: '1:1074754724335:web:5a41c10e5519935b40561a',
  );
}