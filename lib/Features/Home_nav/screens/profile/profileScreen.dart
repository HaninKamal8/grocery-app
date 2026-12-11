
import 'package:flutter/material.dart';
import 'package:projectt/Helpers/AppColors.dart';
import 'package:projectt/Helpers/TextStyle.dart';
import 'ProfileItem.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool notifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Profile",
          style: AppTextStyle.primary24,
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            CircleAvatar(
              radius: 48,
              backgroundColor: AppColors.primaryColor.withOpacity(0.15),
              child: const Icon(
                Icons.person,
                size: 55,
                color: AppColors.brownColor,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              "User Name",
              style: AppTextStyle.black16.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              "user@email.com",
              style: AppTextStyle.black16.copyWith(
                color: Colors.grey,
                fontWeight: FontWeight.normal,
              ),
            ),

            const SizedBox(height: 25),

            const ProfileListTileItem(
              title: "Edit Profile",
              icon: Icons.person_outline,
            ),

            const Divider(indent: 20, endIndent: 20, height: 1),

            const ProfileListTileItem(
              title: "Change Password",
              icon: Icons.lock_outline,
            ),

            const Divider(indent: 20, endIndent: 20, height: 1),

            const ProfileListTileItem(
              title: "My Cards",
              icon: Icons.credit_card_outlined,
            ),

            const Divider(indent: 20, endIndent: 20, height: 1),

            SwitchListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 20),
              value: notifications,
              onChanged: (value) {
                setState(() {
                  notifications = value;
                });
              },
              secondary: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.notifications_outlined,
                  color: AppColors.brownColor,
                ),
              ),
              title: Text(
                "Notifications",
                style: AppTextStyle.black16.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              activeColor: AppColors.primaryColor,
            ),

            const Divider(indent: 20, endIndent: 20, height: 1),

            const ProfileListTileItem(
              title: "Language",
              icon: Icons.language_outlined,
            ),

            const Divider(indent: 20, endIndent: 20, height: 1),

            const ProfileListTileItem(
              title: "Log Out",
              icon: Icons.logout,
              showArrow: false,
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
