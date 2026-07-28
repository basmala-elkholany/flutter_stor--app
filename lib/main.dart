import 'package:flutter/material.dart';
import 'package:shopping_app/Cart.dart';
import 'package:shopping_app/Home2.dart';
import 'package:flutter/material.dart';
import 'package:shopping_app/Profile.dart';
import 'package:shopping_app/Welcome_page.dart';
import 'package:shopping_app/order.dart';

import 'Navegator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
     title: 'flutter Demo',
      theme : ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home:WelcomeScreen(),
    );
  }

}
//class MyHomePage extends StatelessWidget {
 // const MyHomePage({super.Key, required this.title });}