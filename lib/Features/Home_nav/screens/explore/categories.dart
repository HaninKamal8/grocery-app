import 'package:flutter/material.dart';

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
      backgroundColor: const Color(0xffE9D4FF),
    ),
    Category(
      title: "Vegetables",
      image: "assets/images/orange.png",
      backgroundColor: const Color(0xffFFDCC1),
    ),
    Category(
      title: "Meat",
      image: "assets/images/meat.png",
      backgroundColor: const Color(0xffFFD4D7),
    ),
    Category(
      title: "Fish",
      image: "assets/images/fish.png",
      backgroundColor: const Color(0xffFFCBCB),
    ),
    Category(
      title: "Sea food",
      image: "assets/images/seafood.png",
      backgroundColor: const Color(0xffFFE08D),
    ),
    Category(
      title: "Juice",
      image: "assets/images/juice.png",
      backgroundColor: const Color(0xffDDF3C9),
    ),
    Category(
      title: "Egg & Milk",
      image: "assets/images/milk.png",
      backgroundColor: const Color(0xffD7F0FF),
    ),
    Category(
      title: "Ice cream",
      image: "assets/images/icecream.png",
      backgroundColor: const Color(0xffF9D5F6),
    ),
    Category(
      title: "Cake",
      image: "assets/images/cake.png",
      backgroundColor: const Color(0xffFFD39C),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
                  color: Colors.deepOrange,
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
                  fillColor: const Color(0xffF5F5F5),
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

                    return Column(
                      children: [
                        Container(
                          width: 90,
                          height: 90,
                          decoration: BoxDecoration(
                            color: category.backgroundColor,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: SizedBox(
                            width: 60,
                            height: 60,
                            child: FittedBox(
                              fit: BoxFit.contain,
                              child: Image.asset(category.image),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          category.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 15,
                            color: Color(0xff6B3B14),
                          ),
                        ),
                      ],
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