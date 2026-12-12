import 'package:flutter/material.dart';

import 'AppColors.dart';
import 'package:projectt/Helpers/AppColors.dart';

class AppTextStyle {
  AppTextStyle._();

  static const primary24 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryColor,
  );

  static const  heading = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w500,
    color: AppColors.brownColor,
  );

  static const black16 = TextStyle(
    fontSize: 16,
    color: AppColors.blackColor,
  );

  static const orange15 = TextStyle(
    fontSize: 15,
    color: AppColors.primaryColor,
  );

  static const orangeBold16 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryColor,
  );

  static const white20button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.whiteColor,
  );
}
