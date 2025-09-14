import 'package:flutter/material.dart';
import '../components/RoundedRectangularButton.dart';
import '../constants.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flash_chat_flutter/screens/chat_screen.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class RegistrationScreen extends StatefulWidget {
  static String id = 'registration_Screen';
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _auth = FirebaseAuth.instance;
  String email = "";
  String password = "";

  bool showSpinner = false;

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: showSpinner,

      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Stack(
            children: [
              Positioned(
                top: 60,
                left: 10,
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back_sharp),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Hero(
                      tag: 'logo',
                      child: SizedBox(
                        height: 200,
                        child: Image.asset("images/logo.png"),
                      ),
                    ),
                    SizedBox(height: 48),
                    TextField(
                      textAlign: TextAlign.center,
                      onChanged: (value) {
                        email = value;
                      },
                      decoration: kTextFieldDecoration.copyWith(
                        hintText: "Enter your Email",
                      ),
                    ),
                    SizedBox(height: 8),
                    TextField(
                      obscureText: true,
                      textAlign: TextAlign.center,
                      onChanged: (value) {
                        password = value;
                      },
                      decoration: kTextFieldDecoration.copyWith(
                        hintText: "Enter your Password",
                      ),
                    ),

                    RoundedButtonWidget(
                      color: Colors.blueAccent,
                      text: "Register",
                      onPressed: () async {
                        if (email.isEmpty || password.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Please enter email and password"),
                            ),
                          );

                          return;
                        }

                        setState(() {
                          showSpinner = true;
                        });

                        try {
                          final newUser = await _auth
                              .createUserWithEmailAndPassword(
                                email: email,
                                password: password,
                              );

                          setState(() {
                            showSpinner = false;
                          });

                          if (newUser.user != null) {
                            Navigator.pushReplacementNamed(
                              context,
                              ChatScreen.id,
                            );
                          }
                        } on FirebaseAuthException catch (e) {
                          String message = "";
                          if (e.code == "weak-password") {
                            message = "The password provided is too weak.";
                          } else if (e.code == "email-already-in-use") {
                            message =
                                "The account already exists for that email.";
                          } else if (e.code == "invalid-email") {
                            message = "Invalid Email";
                          } else {
                            message =
                                "Registration Failed: ${e.message ?? "unknown error"}";
                          }

                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(SnackBar(content: Text(message)));
                          setState(() {
                            showSpinner = false;
                          });
                        } catch (e) {
                          print(e);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Registration Failed")),
                          );
                        } finally {
                          setState(() {
                            showSpinner = false;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
