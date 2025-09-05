import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:uumplus/screens/forgot_password.dart';
import 'package:uumplus/screens/sign_up_page.dart';
import '../services/auth_service.dart';
import '../widgets/button.dart';
import '../widgets/textfield.dart';
import 'home_page.dart';

class SignInPageScreen extends StatefulWidget {

  const SignInPageScreen({super.key});

  @override

  State<SignInPageScreen> createState() => _LoginScreenState();

}

class _LoginScreenState extends State<SignInPageScreen> {

  final _auth = AuthService();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override

  void dispose() {

    super.dispose();

    _email.dispose();

    _password.dispose();

  }

  @override

  Widget build(BuildContext context) {

    return Scaffold(

      body: Padding(

        padding: const EdgeInsets.symmetric(horizontal: 25),

        child: Column(

          children: [

            const Spacer(),

            const Text("Login",

                style: TextStyle(fontSize: 40, fontWeight: FontWeight.w500)),

            const SizedBox(height: 50),

            CustomTextField(

              hint: "Enter Email",

              label: "Email",

              controller: _email,

            ),

            const SizedBox(height: 20),

            CustomTextField(

              hint: "Enter Password",

              label: "Password",

              controller: _password,

              isPassword: true,

            ),

            const SizedBox(height: 30),

            CustomButton(

              label: "Login",

              onPressed: _login,

            ),

            const SizedBox(height: 20),

            GestureDetector(

              onTap: () {

                Navigator.push(context,

                    MaterialPageRoute(builder: (context) => ForgotPassword()));

              },

              child: const Text("Forgot Password?",

                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),

            ),

            const SizedBox(height: 40),

            const Text("or LogIn with",

                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500)),

            const SizedBox(height: 30),

            Row(

              mainAxisAlignment: MainAxisAlignment.center,

              children: [

                GestureDetector(

                  onTap: () {

                    AuthService().signInWithGoogle(context);

                  },

                  child: Image.asset(

                    "assets/images/google_sign_in.png",

                    height: 45,

                    width: 45,

                    fit: BoxFit.cover,

                  ),

                ),

                const SizedBox(width: 30.0),

                /*GestureDetector(

                  onTap: () {

                    //AuthService().signInWithApple();

                  },

                  child: Image.asset(

                    "images/apple1.png",

                    height: 50,

                    width: 50,

                    fit: BoxFit.cover,

                  ),

                ),
*/
              ],

            ),

            const SizedBox(height: 5),

            Row(mainAxisAlignment: MainAxisAlignment.center, children: [

              const Text("Don't have an account? "),

              InkWell(

                onTap: () => goToSignup(context),

                child: const Text("SignUp", style: TextStyle(color: Colors.red)),

              )

            ]),

            const Spacer()

          ],

        ),

      ),

    );

  }

  goToSignup(BuildContext context) => Navigator.push(

    context,

    MaterialPageRoute(builder: (context) => const SignUpScreen()),

  );

  goToHome(BuildContext context) => Navigator.push(

    context,

    MaterialPageRoute(builder: (context) => const HomeScreen()),

  );

  _login() async {

    final user =

    await _auth.loginUserWithEmailAndPassword(_email.text, _password.text);

    if (user != null) {

      log("User Logged In");

      goToHome(context);

    }

  }

}

