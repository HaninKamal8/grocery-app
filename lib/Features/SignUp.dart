import 'package:flutter/material.dart';

import '../Helpers/AppButton.dart';
import '../Helpers/AppFormField.dart';
import 'Home_nav/screens/home/home.dart';
import 'Home_nav/view.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Color(0xffFF5E00),
          ),
        ),

        title: const Text(
          "Sign Up",
          style: TextStyle(
            color: Color(0xffFF5E00),
            fontSize: 24,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              const SizedBox(height: 20),

              Image.asset(
                "assets/images/SignIn.png",
                height: 220,
              ),

              const SizedBox(height: 35),

              const Text(
                "Please enter your information to\ncreate an account.",
                style: TextStyle(
                  fontSize: 22,
                  color: Color(0xff5D2D10),
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 30),

              const AppFormField(
                hintText: "Email",

              ),

              const SizedBox(height: 18),

              const AppFormField(
                hintText: "Password",
                showEyeIcon: true,
              ),

              const SizedBox(height: 18),

              const AppFormField(
                hintText: "Confirm Password",
                showEyeIcon: true,
              ),

              const SizedBox(height: 35),

              SizedBox(
                height: 55,
                child: AppButton(
                  text: "Sign Up",
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeNav(),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}