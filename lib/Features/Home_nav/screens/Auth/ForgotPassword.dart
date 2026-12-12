
import 'package:flutter/material.dart';
import 'package:projectt/Helpers/AppColors.dart';
import 'package:projectt/Helpers/AppButton.dart';
import 'package:projectt/Helpers/AppFormField.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 21),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Title
              SizedBox(
                height: 55,
                child: Center(
                  child: Text(
                    'Forgot Password',
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 35),

              // Lock Illustration
              Center(
                child: Container(
                  height: 160,
                  width: 190,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF8F1),
                    borderRadius: BorderRadius.circular(45),
                  ),
                  child: Icon(
                    Icons.lock_reset_rounded,
                    size: 105,
                    color: AppColors.primaryColor,
                  ),
                ),
              ),

              const SizedBox(height: 55),

              // Description
              Text(
                'Enter your email address to receive a code '
                    'to reset your password.',
                style: TextStyle(
                  color: AppColors.brownColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 25),

              // Email Field
              const AppFormField(
                hintText: 'Email',
              ),

              const SizedBox(height: 35),

              // Send Code Button
              AppButton(
                text: 'Send Code',
                onPressed: () {
                  // Add your reset password action here
                },
              ),

              const SizedBox(height: 18),

              // Back to Login
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text.rich(
                    TextSpan(
                      text: 'Remember your password? ',
                      style: TextStyle(
                        color: AppColors.brownColor,
                        fontSize: 14,
                      ),
                      children: [
                        TextSpan(
                          text: 'Log In',
                          style: TextStyle(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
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
