
import 'package:flutter/material.dart';
import 'package:projectt/Helpers/AppColors.dart';

class AppFormField extends StatefulWidget {
  const AppFormField({
    super.key,
    required this.hintText,
    this.showEyeIcon = false,
  });

  final String hintText;
  final bool showEyeIcon;

  @override
  State<AppFormField> createState() => _AppFormFieldState();
}

class _AppFormFieldState extends State<AppFormField> {
  bool isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: widget.showEyeIcon && !isPasswordVisible,

      decoration: InputDecoration(
        hintText: widget.hintText,

        suffixIcon: widget.showEyeIcon
            ? IconButton(
          onPressed: () {
            setState(() {
              isPasswordVisible = !isPasswordVisible;
            });
          },
          icon: Icon(
            isPasswordVisible
                ? Icons.visibility
                : Icons.visibility_off,
            color: AppColors.primaryColor,
          ),
        )
            : null,

        filled: true,
        fillColor: AppColors.softGreyColor,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
