
import 'package:flutter/material.dart';
import 'package:projectt/Helpers/AppColors.dart';
import 'package:projectt/Helpers/TextStyle.dart';

class ProfileListTileItem extends StatelessWidget {
  const ProfileListTileItem({
    super.key,
    required this.title,
    required this.icon,
    this.showArrow = true,
    this.onTap,
  });

  final String title;
  final IconData icon;
  final bool showArrow;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap ?? () {},
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),

      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.primaryColor.withOpacity(0.10),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          color: AppColors.brownColor,
        ),
      ),

      title: Text(
        title,
        style: AppTextStyle.black16.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),

      trailing: showArrow
          ? const Icon(Icons.arrow_forward_ios, size: 16)
          : null,
    );
  }
}
