import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import 'auth_screen.dart';

class ProfileScreen extends StatefulWidget {

  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState
    extends State<ProfileScreen> {

  final AuthService _authService =
      AuthService();

  final user =
      FirebaseAuth.instance.currentUser;

  late TextEditingController
      nameController;

  bool isLoading = false;

  @override
  void initState() {

    super.initState();

    nameController =
        TextEditingController(

      text:
          user?.displayName ??
              "",
    );
  }

  Future<void> updateName() async {

    try {

      setState(() {

        isLoading = true;
      });

      await user!
          .updateDisplayName(

        nameController.text.trim(),
      );

      await user!.reload();

      setState(() {

        isLoading = false;
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content: Text(
            "Profile Updated Successfully",
          ),
        ),
      );
    } catch (e) {

      setState(() {

        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    final updatedUser =
        FirebaseAuth
            .instance.currentUser;

    final String name =
        updatedUser?.displayName ??
            "User";

    final String email =
        updatedUser?.email ??
            "No Email";

    final String firstLetter =
        name.isNotEmpty
            ? name[0]
                .toUpperCase()
            : "U";

    return Scaffold(

      backgroundColor:
          const Color(0xFFF6F0F7),

      appBar: AppBar(

        backgroundColor:
            const Color(0xFFF6F0F7),

        elevation: 0,

        title: const Text(

          "Profile",

          style: TextStyle(
            color: Colors.black,
          ),
        ),
      ),

      body: SingleChildScrollView(

        padding:
            const EdgeInsets.all(24),

        child: Column(

          children: [

            const SizedBox(
                height: 30),

            CircleAvatar(

              radius: 60,

              backgroundColor:
                  Colors.white,

              child: Text(

                firstLetter,

                style: const TextStyle(

                  fontSize: 42,

                  fontWeight:
                      FontWeight.bold,

                  color:
                      Color(0xFFC8A2C8),
                ),
              ),
            ),

            const SizedBox(
                height: 24),

            TextField(

              controller:
                  nameController,

              readOnly: true,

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
                          18),

                  borderSide:
                      BorderSide.none,
                ),

                suffixIcon:
                    IconButton(

                  icon: const Icon(

                    Icons.edit,

                    color:
                        Color(0xFFC8A2C8),
                  ),

                  onPressed: () {

                    showDialog(

                      context:
                          context,

                      builder: (_) {

                        final editController =
                            TextEditingController(

                          text:
                              nameController
                                  .text,
                        );

                        return AlertDialog(

                          title:
                              const Text(
                            "Edit Name",
                          ),

                          content:
                              TextField(

                            controller:
                                editController,

                            autofocus:
                                true,
                          ),

                          actions: [

                            TextButton(

                              onPressed:
                                  () {

                                Navigator.pop(
                                    context);
                              },

                              child:
                                  const Text(
                                "Cancel",
                              ),
                            ),

                            TextButton(

                              onPressed:
                                  () {

                                setState(() {

                                  nameController
                                          .text =
                                      editController
                                          .text;
                                });

                                Navigator.pop(
                                    context);
                              },

                              child:
                                  const Text(
                                "Save",
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
              ),
            ),

            const SizedBox(
                height: 16),

            Container(

              width:
                  double.infinity,

              padding:
                  const EdgeInsets.all(
                      18),

              decoration:
                  BoxDecoration(

                color: Colors.white,

                borderRadius:
                    BorderRadius.circular(
                        18),
              ),

              child: Text(

                email,

                style: const TextStyle(

                  fontSize: 16,

                  color: Colors.grey,
                ),
              ),
            ),

            const SizedBox(
                height: 30),

            SizedBox(

              width:
                  double.infinity,

              height: 58,

              child:
                  ElevatedButton(

                style:
                    ElevatedButton
                        .styleFrom(

                  backgroundColor:
                      const Color(
                          0xFFC8A2C8),

                  foregroundColor:
                      Colors.white,

                  shape:
                      RoundedRectangleBorder(

                    borderRadius:
                        BorderRadius.circular(
                            18),
                  ),
                ),

                onPressed:
                    isLoading
                        ? null
                        : updateName,

                child:
                    isLoading

                        ? const CircularProgressIndicator(
                            color:
                                Colors.white,
                          )

                        : const Text(

                            "Update Profile",

                            style:
                                TextStyle(

                              fontSize:
                                  18,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
              ),
            ),

            const SizedBox(
                height: 40),

            SizedBox(

              width:
                  double.infinity,

              height: 60,

              child:
                  ElevatedButton(

                style:
                    ElevatedButton
                        .styleFrom(

                  backgroundColor:
                      Colors.red,

                  foregroundColor:
                      Colors.white,

                  shape:
                      RoundedRectangleBorder(

                    borderRadius:
                        BorderRadius.circular(
                            20),
                  ),
                ),

                onPressed:
                    () async {

                  await _authService
                      .logout();

                  Navigator
                      .pushAndRemoveUntil(

                    context,

                    MaterialPageRoute(

                      builder: (_) =>
                          AuthScreen(),
                    ),

                    (route) => false,
                  );
                },

                child: const Text(

                  "Logout",

                  style: TextStyle(

                    fontSize: 18,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

