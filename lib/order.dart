import 'package:flutter/material.dart';
import 'package:shopping_app/OrderItem.dart';

/// Flutter code sample for [TabBar].

class OrderScreen extends StatelessWidget {
  OrderScreen({super.key});

  List<String> name = ['Order#345', 'Order#346', 'Order#347'];

  List<String> prices = ['700', '452', '281'];
  List<String> statue = ["Delivered", "Cancelled", "Delivered"];
  List<String> dates = [
    "October 26 ,2014",
    "October 2 ,2016",
    "October 15 ,2017",
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Orders',
            style: TextStyle(
              color: Color(0xffFF5E00),
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          bottom: TabBar(
            dividerColor: Colors.grey,
            indicatorColor: Color(0xffFF5E00),
            labelStyle: TextStyle(
              fontSize: 20,
              decorationColor: Color(0xff6D3805),
            ),

            unselectedLabelStyle: TextStyle(
              fontSize: 18,
              color: Colors.grey.shade500,
            ),
            tabs: <Widget>[
              Tab(text: 'On Going'),
              Tab(text: ' History'),
            ],
          ),
        ),
        body: TabBarView(
          children: <Widget>[
        ListView.builder(
        itemCount: name.length,
          itemBuilder: (context, index) {
            return Orderitem(
              name: name[index],
              prices: prices[index],
              statue: statue[index],
              dates: dates[index],
            );
          },
        ),
            ListView.builder(
              itemCount: name.length,
              itemBuilder: (context, index) {
                return Orderitem(
                  name: name[index],
                  prices: prices[index],
                  statue: statue[index],
                  dates: dates[index],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
