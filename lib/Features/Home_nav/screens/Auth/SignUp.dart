import 'package:flutter/material.dart';

import '../../../../Helpers/AppButton.dart';
import '../../../../Helpers/AppFormField.dart';
import '../home/home.dart';
import '../../view.dart';
import 'package:projectt/Helpers/AppColors.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,

      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        centerTitle: true,


        title: const Text(
          "Sign Up",
          style: TextStyle(
            color: AppColors.primaryColor,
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
                  color: AppColors.brownColor,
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
