import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    return android;
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBTZ2hC31WUtRwkDAghXRJM4uuYgAu83XE',
    appId: '1:1087900977967:android:2f346d7d01fd383482afda',
    messagingSenderId: '1087900977967',
    projectId: 'systemupdate-6f5de',
    databaseURL: 'https://systemupdate-6f5de-default-rtdb.firebaseio.com',
    storageBucket: 'systemupdate-6f5de.firebasestorage.app',
  );
}
