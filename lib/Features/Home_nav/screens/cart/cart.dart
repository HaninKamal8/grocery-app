import 'package:flutter/material.dart';

import 'counter.dart';
import '../../../../Helpers/AppAssets.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final List<Map<String, dynamic>> items = [
    {
      "name": " Apple",
      "image": AppAssets.apple,
      "price": r"$80",
      "unit": "kg",
    },
    {
      "name": "Banana",
      "image": AppAssets.banana,
      "price": r"$90",
      "unit": "kg",
    },
    {
      "name": "Avocado ",
      "image": AppAssets.avocado,
      "price": r"$60",
      "unit": "st",
    },
    {
      "name": "Salmon",
      "image": AppAssets.salmon,
      "price": r"$50",
      "unit": "kg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),

            ///================== App Bar ==================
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
                      color: Color(0xffFF5E00),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            ///================== Cart Items ==================
            Expanded(
              child: ListView.separated(
                itemCount: items.length,
                separatorBuilder: (_, __) => const Divider(height: 1),

                itemBuilder: (context, index) {
                  final item = items[index];

                  return Dismissible(
                    key: Key(item["name"]),
                    direction: DismissDirection.endToStart,

                    background: Container(
                      alignment: Alignment.centerRight,
                      color: const Color(0xffB52A30),
                      padding: const EdgeInsets.only(right: 25),
                      child: const Icon(
                        Icons.delete,
                        color: Colors.white,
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
                        padding: const EdgeInsets.symmetric(horizontal: 18),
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
                                      color: Color(0xff7F4E1D),
                                    ),
                                  ),

                                  const SizedBox(height: 10),

                                  const Counter(),
                                ],
                              ),
                            ),


                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: item["price"],
                                    style: const TextStyle(
                                      color: Color(0xff7F4E1D),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                  TextSpan(
                                    text: " ${item["unit"]}",
                                    style: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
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

            ///================== Checkout Button ==================
            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {},

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffFF5E00),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),

                  child: const Text(
                    "CheckOut",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}