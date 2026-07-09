import 'package:flutter/material.dart';

class AppFormField extends StatelessWidget {
    const AppFormField({
    super.key,
    required this.hintText,
    this.showEyeIcon = false,
  });
 final String hintText;
 final bool ? showEyeIcon;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        hintText: hintText,
        suffixIcon:
        showEyeIcon == false?
        Icon(
          Icons.remove_red_eye_outlined,
          color: Color(0xffFF5E00),
        ) : null,
        filled: true,
        fillColor: const Color(0xffF5F5F5),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}