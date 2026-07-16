import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBuI5yypcW4t6_FJxxapkSLPefBevShTe0",
            authDomain: "acil-durum-app-jl039f.firebaseapp.com",
            projectId: "acil-durum-app-jl039f",
            storageBucket: "acil-durum-app-jl039f.appspot.com",
            messagingSenderId: "321009670056",
            appId: "1:321009670056:web:21411a3172f0cd6b36af9d"));
  } else {
    await Firebase.initializeApp();
  }
}
