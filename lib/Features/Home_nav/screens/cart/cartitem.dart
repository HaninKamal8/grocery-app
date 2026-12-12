import 'package:flutter/material.dart';

import 'counter.dart';
import 'package:projectt/Helpers/AppColors.dart';

class CartItemWidget extends StatelessWidget {
  const CartItemWidget({
    super.key,
    required this.name,
    required this.image,
    required this.price,
    required this.unit,
  });

  final String name;
  final String image;
  final String price;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(name),
      direction: DismissDirection.endToStart,

      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: AppColors.deleteColor,
        child: const Icon(
          Icons.delete,
          color: AppColors.whiteColor,
        ),
      ),

      onDismissed: (_) {},

      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 12,
        ),
        child: Row(
          children: [
            Image.asset(
              image,
              width: 65,
              height: 65,
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkBrownColor,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Counter(),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}
