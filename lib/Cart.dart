import 'package:flutter/material.dart';
import 'package:shopping_app/Fruit.dart';
import 'package:shopping_app/item.dart';

class CartScreen extends StatelessWidget {
   CartScreen({super.key});

  List<String>name=['Red Apple',
    'Original Banana',
    'Avocado',
    ];
  List<String>image=[
    "assets/images/purepng 1.png",
    "assets/images/purepng 1.png",
    "assets/images/Avocado-PNG-Clipart 1.png",
  ];

  List<String>price=[
    "4.99",
    '5.99',
   ' 24',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: Text('Cart',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xffFF5E00),
          ),
        ),
      ),
    body: Column(
      children: [

        Expanded(child:
        ListView.builder(
          itemCount: name.length,
          itemBuilder:(context, index) {
          return FruitItem(

            name: name[index],
            image: image[index],
            price: price[index],
          );

        }
          , ))

      ],
    ),

     );

  }
}
