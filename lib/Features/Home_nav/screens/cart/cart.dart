
import 'package:flutter/material.dart';

import 'counter.dart';
import '../../../../Helpers/AppAssets.dart';
import '../../../../Helpers/AppButton.dart';
import 'package:projectt/Helpers/AppColors.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final List<Map<String, dynamic>> items = [
    {
      "name": "Apple",
      "image": AppAssets.apple,
      "price": "80 EGP",
    },
    {
      "name": "Banana",
      "image": AppAssets.banana,
      "price": "90 EGP",
    },
    {
      "name": "Avocado",
      "image": AppAssets.avocado,
      "price": "60 EGP",
    },
    {
      "name": "Salmon",
      "image": AppAssets.salmon,
      "price": "50 EGP",
    },
    {
      "name": "Orange",
      "image": AppAssets.orange,
      "price": "50 EGP",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),

            //================== App Bar ==================

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Text(
                    "Cart",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            //================== Cart Items ==================

            Expanded(
              child: ListView.separated(
                itemCount: items.length,
                separatorBuilder: (_, __) =>
                const Divider(height: 1),

                itemBuilder: (context, index) {
                  final item = items[index];

                  return Dismissible(
                    key: Key(item["name"]),
                    direction: DismissDirection.endToStart,

                    background: Container(
                      alignment: Alignment.centerRight,
                      color: AppColors.errorColor,
                      padding: const EdgeInsets.only(right: 25),
                      child: const Icon(
                        Icons.delete,
                        color: AppColors.whiteColor,
                        size: 30,
                      ),
                    ),

                    onDismissed: (direction) {
                      setState(() {
                        items.removeAt(index);
                      });
                    },

                    child: SizedBox(
                      height: 100,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                        ),
                        child: Row(
                          children: [
                            Image.asset(
                              item["image"],
                              width: 60,
                              height: 60,
                              fit: BoxFit.contain,
                            ),

                            const SizedBox(width: 15),

                            Expanded(
                              child: Column(
                                mainAxisAlignment:
                                MainAxisAlignment.center,
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item["name"],
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.darkBrownColor,
                                    ),
                                  ),

                                  const SizedBox(height: 10),

                                  const Counter(),
                                ],
                              ),
                            ),

                            Text(
                              item["price"],
                              style: const TextStyle(
                                color: AppColors.darkBrownColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            //================== Cart Summary ==================

            Container(
              padding: const EdgeInsets.fromLTRB(16, 15, 16, 20),
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadowColor,
                    blurRadius: 10,
                    offset: const Offset(0, -3),
                  ),
                ],
              ),

              child: Column(
                children: [
                  // Promo Code

                  TextField(
                    decoration: InputDecoration(
                      hintText: "Apply Promo Code",
                      hintStyle: const TextStyle(
                        color: AppColors.hintColor,
                        fontSize: 14,
                      ),

                      prefixIcon: const Icon(
                        Icons.confirmation_number_outlined,
                        color: AppColors.hintColor,
                        size: 20,
                      ),

                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 12,
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: AppColors.lightBorderColor,
                        ),
                      ),

                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: AppColors.lightBorderColor,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Subtotal

                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Subtotal",
                        style: TextStyle(fontSize: 14),
                      ),

                      Text(
                        "27.37 EGP",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // Delivery

                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Delivery",
                        style: TextStyle(fontSize: 14),
                      ),

                      Text(
                        "Free",
                        style: TextStyle(
                          color: AppColors.deliveredColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Divider(),
                  ),

                  // Total

                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "27.37 EGP",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.blackColor,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // Checkout Button

                  AppButton(
                    text: "Proceed to Checkout (27.37 EGP)",
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
