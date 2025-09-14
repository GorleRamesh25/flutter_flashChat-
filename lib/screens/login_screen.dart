import 'package:flash_chat_flutter/constants.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../components/RoundedRectangularButton.dart';
import 'package:flash_chat_flutter/screens/chat_screen.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class LoginScreen extends StatefulWidget {
  static String id = 'login_Screen';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _auth = FirebaseAuth.instance;
  String email = "";
  String password = "";
  bool showSpinner = false;

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: showSpinner,
      progressIndicator: CircularProgressIndicator(color: Colors.orange),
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
                      color: Colors.lightBlueAccent,
                      text: "Log In",
                      onPressed: () async {
                        FocusScope.of(context).unfocus();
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
                          final user = await _auth.signInWithEmailAndPassword(
                            email: email,
                            password: password,
                          );
                          if (user.user != null) {
                            Navigator.pushNamed(context, ChatScreen.id);
                            setState(() {
                              showSpinner = false;
                            });
                          }
                        } on FirebaseAuthException catch (e) {
                          String message = "";

                          if (e.code == "user-not-found") {
                            message = "No user found for that email.";
                          } else if (e.code == "wrong-password") {
                            message = "Wrong password provided.";
                          } else if (e.code == "invalid-email") {
                            message = "Invalid email address.";
                          } else if (e.code == "invalid-credential") {
                            message = "Invalid email or password.";
                          } else {
                            message =
                                "Login Failed: ${e.message ?? "Unknown error"}";
                          }

                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(SnackBar(content: Text(message)));
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Something Went wrong!")),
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
