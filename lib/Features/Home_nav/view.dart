import  'package:flutter/material.dart';
import 'package:projectt/Features/Home_nav/screens/orders/ordersScreen.dart';

import 'screens/cart/cart.dart';
import 'screens/explore/categories.dart';
import 'screens/home/home.dart';

import 'screens/profile/profileScreen.dart';
import 'package:projectt/Helpers/AppColors.dart';

class HomeNav extends StatefulWidget {
  final int initialIndex;

  const HomeNav({
    super.key,
    this.initialIndex = 0,
  });

  @override
  State<HomeNav> createState() => _HomeNavState();
}

class _HomeNavState extends State<HomeNav> {
  late int currentIndex;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.initialIndex;
  }


  final List<Widget> screens =  [
    HomePageScreen(),
    CategoriesScreen(),
    CartScreen(),
    OrdersScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],

      bottomNavigationBar:

       BottomNavigationBar(
        currentIndex: currentIndex,

         backgroundColor: AppColors.navBackgroundColor,
         type: BottomNavigationBarType.fixed,
         selectedItemColor: AppColors.primaryColor,
         unselectedItemColor: AppColors.darkBrownColor,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            activeIcon: Icon(Icons.search),
            label: "Search",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            activeIcon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.storefront_outlined),
            activeIcon: Icon(Icons.storefront_rounded),
            label: "Orders",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
