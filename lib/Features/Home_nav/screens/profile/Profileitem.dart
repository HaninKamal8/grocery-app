import 'package:flutter/material.dart';
import 'package:projectt/Helpers/AppColors.dart';
import 'package:projectt/Helpers/TextStyle.dart';

class ProfileListTileItem extends StatelessWidget {
  const ProfileListTileItem({
    super.key,
    required this.title, required this.icon,
    this.showArrow = true, this.onTap,
  });

  final String title;
  final IconData icon;
  final bool showArrow;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,

      leading: Icon(
        icon,
        color: AppColors.brownColor,
          fontWeight: FontWeight.bold
      ),

      title: Text(
        title,
        style: AppTextStyle.black16.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),

      trailing: showArrow
          ? const Icon(
        Icons.keyboard_arrow_right,
        color: AppColors.brownColor,
          fontWeight: FontWeight.bold
      )
          : null,
    );
  }
}



































































