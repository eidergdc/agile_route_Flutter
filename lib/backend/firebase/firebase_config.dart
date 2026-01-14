import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyD5la6V0QRz2_06QJ8pJVpOO9LxQHHIcTw",
            authDomain: "agile-route-app.firebaseapp.com",
            projectId: "agile-route-app",
            storageBucket: "agile-route-app.appspot.com",
            messagingSenderId: "58984612272",
            appId: "1:58984612272:web:bb419b142e0d4ce42c9675"));
  } else {
    await Firebase.initializeApp();
  }
}
