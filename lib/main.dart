import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'screens/splash_screen.dart';

void main() async {

  WidgetsFlutterBinding
      .ensureInitialized();

  await Firebase.initializeApp(

    options:
        DefaultFirebaseOptions
            .currentPlatform,
  );

  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner:
          false,

      title: 'Aurela',

      theme: ThemeData(

        scaffoldBackgroundColor:
            const Color(0xFFF6F0F7),

        fontFamily: 'Poppins',
      ),

      home: SplashScreen(),
    );
  }
}