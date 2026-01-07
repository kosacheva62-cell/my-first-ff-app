import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBZt5NOn1pT4Mdh48PsnnbgnS37Nq7L1YM",
            authDomain: "zen-space-0ya6ry.firebaseapp.com",
            projectId: "zen-space-0ya6ry",
            storageBucket: "zen-space-0ya6ry.firebasestorage.app",
            messagingSenderId: "389417690510",
            appId: "1:389417690510:web:ed674b6f74d5f7f2b3b0df"));
  } else {
    await Firebase.initializeApp();
  }
}
