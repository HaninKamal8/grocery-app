
import 'package:flutter/material.dart';
import 'package:projectt/Helpers/AppColors.dart';
import '../home/categoryItem.dart';


class Category {
  final String title;
  final String image;
  final Color backgroundColor;

  Category({
    required this.title,
    required this.image,
    required this.backgroundColor,
  });
}

class CategoriesScreen extends StatelessWidget {
  CategoriesScreen({super.key});

  final List<Category> categories = [
    Category(
      title: "Fruits",
      image: "assets/images/enab.png",
      backgroundColor: AppColors.lavenderColor,
    ),
    Category(
      title: "Vegetables",
      image: "assets/images/orange.png",
      backgroundColor: AppColors.peachColor,
    ),
    Category(
      title: "Meat",
      image: "assets/images/meat.png",
      backgroundColor: AppColors.pinkColor,
    ),
    Category(
      title: "Fish",
      image: "assets/images/fish.png",
      backgroundColor: AppColors.lightPinkColor,
    ),
    Category(
      title: "Sea food",
      image: "assets/images/seafood.png",
      backgroundColor: AppColors.yellowColor,
    ),
    Category(
      title: "Juice",
      image: "assets/images/juice.png",
      backgroundColor: AppColors.lightGreenColor,
    ),
    Category(
      title: "Egg & Milk",
      image: "assets/images/milk.png",
      backgroundColor: AppColors.lightBlueColor,
    ),
    Category(
      title: "Ice cream",
      image: "assets/images/icecream.png",
      backgroundColor: AppColors.lightPurpleColor,
    ),
    Category(
      title: "Cake",
      image: "assets/images/cake.png",
      backgroundColor: AppColors.lightOrangeColor,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const Text(
                "Categories",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryColor,
                ),
              ),

              const SizedBox(height: 25),

              TextField(
                decoration: InputDecoration(
                  hintText: "Search",
                  prefixIcon: const Icon(
                    Icons.search,
                    size: 30,
                  ),
                  filled: true,
                  fillColor: AppColors.softGreyColor,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 32),

              Expanded(
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  itemCount: categories.length,
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.72,
                  ),

                  itemBuilder: (context, index) {
                    final category = categories[index];

                    return CategoryItem(
                      title: category.title,
                      imagePath: category.image,
                      bgColor: category.backgroundColor,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
