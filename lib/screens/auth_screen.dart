import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'home_screen.dart';

class AuthScreen extends StatefulWidget {
  @override
  State<AuthScreen> createState() =>
      _AuthScreenState();
}

class _AuthScreenState
    extends State<AuthScreen> {

  bool isLogin = true;

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final nameController =
      TextEditingController();

  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  Future<void> handleAuth() async {

    try {

      if (isLogin) {

        /// LOGIN
        await _auth
            .signInWithEmailAndPassword(

          email:
              emailController.text.trim(),

          password:
              passwordController.text.trim(),
        );

      } else {

        /// REGISTER
        UserCredential userCredential =
            await _auth
                .createUserWithEmailAndPassword(

          email:
              emailController.text.trim(),

          password:
              passwordController.text.trim(),
        );

        /// SAVE NAME
        await userCredential.user!
            .updateDisplayName(
          nameController.text.trim(),
        );
      }

      Navigator.pushReplacement(

        context,

        MaterialPageRoute(
          builder: (_) => HomeScreen(),
        ),
      );

    } on FirebaseAuthException catch (e) {

      String message =
          "Authentication failed";

      if (e.code ==
          'email-already-in-use') {

        message =
            "Email already in use";

      } else if (e.code ==
          'invalid-email') {

        message =
            "Invalid email";

      } else if (e.code ==
          'weak-password') {

        message =
            "Password too weak";

      } else if (e.code ==
              'user-not-found' ||
          e.code ==
              'wrong-password') {

        message =
            "Incorrect email or password";
      }

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content: Text(message),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFFF6F0F7),

      body: Center(

        child: SingleChildScrollView(

          padding:
              const EdgeInsets.all(24),

          child: Column(

            children: [

              const Text(

                "Aurela",

                style: TextStyle(

                  fontSize: 44,

                  fontWeight:
                      FontWeight.bold,

                  color:
                      Color(0xFFC8A2C8),
                ),
              ),

              const SizedBox(height: 10),

              Text(

                isLogin
                    ? "Welcome Back"
                    : "Create Account",

                style: const TextStyle(

                  fontSize: 18,

                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 40),

              /// FULL NAME
              if (!isLogin)

                Column(

                  children: [

                    TextField(

                      controller:
                          nameController,

                      decoration:
                          InputDecoration(

                        hintText:
                            "Full Name",

                        filled: true,

                        fillColor:
                            Colors.white,

                        border:
                            OutlineInputBorder(

                          borderRadius:
                              BorderRadius.circular(
                                  20),

                          borderSide:
                              BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 20),
                  ],
                ),

              /// EMAIL
              TextField(

                controller:
                    emailController,

                decoration:
                    InputDecoration(

                  hintText: "Email",

                  filled: true,

                  fillColor:
                      Colors.white,

                  border:
                      OutlineInputBorder(

                    borderRadius:
                        BorderRadius.circular(
                            20),

                    borderSide:
                        BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// PASSWORD
              TextField(

                controller:
                    passwordController,

                obscureText: true,

                decoration:
                    InputDecoration(

                  hintText: "Password",

                  filled: true,

                  fillColor:
                      Colors.white,

                  border:
                      OutlineInputBorder(

                    borderRadius:
                        BorderRadius.circular(
                            20),

                    borderSide:
                        BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// BUTTON
              SizedBox(

                width: double.infinity,

                height: 60,

                child: ElevatedButton(

                  style:
                      ElevatedButton.styleFrom(

                    backgroundColor:
                        const Color(
                            0xFFC8A2C8),

                    foregroundColor:
                        Colors.white,

                    shape:
                        RoundedRectangleBorder(

                      borderRadius:
                          BorderRadius.circular(
                              20),
                    ),
                  ),

                  onPressed: handleAuth,

                  child: Text(

                    isLogin
                        ? "Login"
                        : "Register",

                    style:
                        const TextStyle(

                      fontSize: 20,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              TextButton(

                onPressed: () {

                  setState(() {

                    isLogin = !isLogin;
                  });
                },

                child: Text(

                  isLogin
                      ? "Don't have an account? Register"
                      : "Already have an account? Login",

                  style: const TextStyle(

                    color:
                        Color(0xFFC8A2C8),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

