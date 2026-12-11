import 'package:flutter/material.dart';
import 'package:projectt/Features/Home_nav/screens/home/productCard.dart';

import '../../view.dart';
import 'categoryItem.dart';



class HomePageScreen extends StatelessWidget {
  const HomePageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> categories = [
      {
        "title": "Fruits",
        "image": "assets/images/enab.png",
        "color": const Color(0xffEDD0FF),
      },
      {
        "title": "Vegetables",
        "image": "assets/images/orange.png",
        "color": const Color(0xffFFD9BA),
      },
      {
        "title": "Meat",
        "image": "assets/images/meat.png",
        "color": const Color(0xffFACCCC),
      },
      {
        "title": "Fish",
        "image": "assets/images/fish.png",
        "color": const Color(0xffFBC1BD),
      },
    ];

    final List<Map<String, String>> products = [
      {
        "name": "Red Apple",
        "image": "assets/images/apple.png",
        "price": "\$4.99",
      },
      {
        "name": "Banana",
        "image": "assets/images/banana.png",
        "price": "\$5.99",
      },
      {
        "name": "Orange",
        "image": "assets/images/orange.png",
        "price": "\$3.99",
      },
      {
        "name": "Fresh Meat",
        "image": "assets/images/meat.png",
        "price": "\$12.99",
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF7F7F7),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),

          children: [
            //================ Greeting =================

            const Text(
              "Hello, User 👋",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xff5D2D10),
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              "What are you looking for today?",
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),
            ///================ Banner =================

            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                "assets/images/banner.png",
                height: 170,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 30),

            ///================ Categories =================

            const _SectionHeader(title: "Categories"),
            const SizedBox(height: 20),

            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final item = categories[index];

                  return Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: CategoryItem(
                      title: item["title"],
                      imagePath: item["image"],
                      bgColor: item["color"],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 30),

            ///================ Popular Deals =================

            const _SectionHeader(title: "Popular Deals"),

            const SizedBox(height: 20),

            SizedBox(
              height: 250,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final item = products[index];

                  return ProductCard(
                    name: item["name"]!,
                    imagePath: item["image"]!,
                    price: item["price"]!,
                  );
                },
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}


class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xff5D2D10),
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => const HomeNav(initialIndex: 1),
              ),
            );
          },
          child: const Text(
            "See All",
            style: TextStyle(
              color: Color(0xffFF5E00),
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}



