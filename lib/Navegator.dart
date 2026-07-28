import 'package:flutter/material.dart';
import 'package:shopping_app/Welcome_page.dart';
import 'package:shopping_app/item.dart';
import 'package:shopping_app/screen.dart';
import 'package:shopping_app/sign_up.dart';
import 'package:shopping_app/view.dart';

import 'Cart.dart';
import 'CategoryItem.dart';
import 'Home.dart';
import 'Profile.dart';
import 'login.dart';
import 'order.dart';

class HomeNavigator extends StatefulWidget {
  const HomeNavigator({super.key});

  @override
  State<HomeNavigator> createState() => _HomeNavigatorState();
}

class _HomeNavigatorState extends State<HomeNavigator> {
  int currentIndex = 0;
  List<Widget> screen = [


    CategoriesScreen(),
    OrderScreen(),
    ProfileScreen(),
    CartScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: screen[currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: BottomNavigationBar(
          elevation: 0,
          currentIndex: currentIndex,
          backgroundColor: Colors.transparent,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Color(0xffFF5E00),
          unselectedItemColor: Color(0xff6D3805),
          onTap: (value) {
            setState(() {
              currentIndex = value;
            });
          },
          items: [
              BottomNavigationBarItem(
              icon: Icon(Icons.category_outlined),
              label: 'Category',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.border_all),
              label: 'Order',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Profile'),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart),
              label: 'Cart',
            ),
          ],
        ),
      ),
    );
  }
}
