import 'package:flutter/material.dart';
import 'shop_screen.dart';
import 'cart_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int index = 0;

  final screens = [
    const ShopScreen(),
    const ShopScreen(),
    const CartPage(),
    const ProfilePage(),
  ];

  void changeTab(int i) {

    setState(() {
      index = i;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: screens[index],

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
            ),
          ],
        ),

        child: BottomNavigationBar(
          currentIndex: index,
          onTap: changeTab,

          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.grey,

          backgroundColor: Colors.white,
          elevation: 0,

          type: BottomNavigationBarType.fixed,

          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
          ),

          items: const [

            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Shop",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.grid_view),
              label: "Category",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart),
              label: "Cart",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Profile",
            ),

          ],
        ),
      ),
    );
  }
}