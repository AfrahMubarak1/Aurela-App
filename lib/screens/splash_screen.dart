import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'auth_screen.dart';
import 'home_screen.dart';

class SplashScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    final user =
        FirebaseAuth.instance.currentUser;

    return AnimatedSplashScreen(

      splash: Column(

        mainAxisAlignment:
            MainAxisAlignment.center,

        children: [

          const Icon(

            Icons.shopping_bag_rounded,

            size: 90,

            color: Color(0xFFC8A2C8),
          ),

          const SizedBox(height: 20),

          const Text(

            "Aurela",

            style: TextStyle(

              fontSize: 42,

              fontWeight:
                  FontWeight.bold,

              color:
                  Color(0xFFC8A2C8),
            ),
          ),

          const SizedBox(height: 10),

          const Text(

            "Elegance in Every Style",

            style: TextStyle(

              fontSize: 16,

              color: Colors.grey,
            ),
          ),
        ],
      ),

      backgroundColor:
          const Color(0xFFF6F0F7),

      splashIconSize: 320,

      duration: 2500,

      nextScreen:
          user != null
              ? HomeScreen()
              : AuthScreen(),
    );
  }
}