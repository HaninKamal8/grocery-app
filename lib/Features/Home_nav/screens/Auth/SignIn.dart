import 'package:flutter/material.dart';
import 'package:projectt/Features/Home_nav/view.dart';

import '../../../../Helpers/AppButton.dart';
import '../../../../Helpers/AppColors.dart';
import '../../../../Helpers/AppFormField.dart';
import '../../../../Helpers/TextStyle.dart';

import 'ForgotPassword.dart';
import 'SignUp.dart';


class SignIn extends StatelessWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,

      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        centerTitle: true,

        title: Text(
          "Log In",
          style: AppTextStyle.primary24,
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
                height: 230,
              ),

              const SizedBox(height: 40),

              Text(
                "Enter your Email and\npassword to access your account",
                style: AppTextStyle.heading,
              ),

              const SizedBox(height: 30),

              const AppFormField(
                hintText: "Email",
              ),

              const SizedBox(height: 20),

              const AppFormField(
                hintText: "Password",
                showEyeIcon: true,
              ),

              const SizedBox(height: 10),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ForgotPasswordScreen(),
                      ),
                    );
                  },
                  child: Text(
                    'Forgot Password',
                    style: TextStyle(
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              SizedBox(
                height: 55,
                child: AppButton(
                  text: "Log In",
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (context) => const HomeNav(),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Text(
                    "Don't have an account? ",
                    style: AppTextStyle.black16,
                  ),

                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (context) => const SignUp(),
                        ),
                      );
                    },

                    child: Text(
                      "Sign Up",
                      style: AppTextStyle.orangeBold16,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
