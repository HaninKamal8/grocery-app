
import 'package:flutter/material.dart';
import 'package:projectt/Helpers/AppColors.dart';

class CategoryItem extends StatelessWidget {
  final String title;
  final String imagePath;
  final Color bgColor;

  const CategoryItem({
    super.key,
    required this.title,
    required this.imagePath,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Material(
          color: bgColor,
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,

          child: InkWell(
            customBorder: const CircleBorder(),

            onTap: () {},

            splashColor: AppColors.brownColor.withOpacity(0.25),
            highlightColor: AppColors.brownColor.withOpacity(0.10),

            child: SizedBox(
              width: 90,
              height: 90,
              child: Center(
                child: Image.asset(
                  imagePath,
                  height: 50,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 8),

        Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: AppColors.brownColor,
          ),
        ),
      ],
    );
  }
}
