import 'package:flutter/material.dart';
import 'package:shopping_app/CategoryItem.dart';
class CategoriesScreen extends StatelessWidget {
   CategoriesScreen({super.key});

  List<String>labels=['Fruits',
    'vegtables',
    'Meat',
    'Fish',];
  List<String>images=['assets/images/fruit.png',
    'assets/images/noun_pumpkin.png','assets/images/Group.png','assets/images/Vector.png'];
  List<int>colors=[
    0xFFFFF3c7,
    0xFFEDD0FF,
    0xFFFFD9BA,
    0xFFEDD0FF,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         bottom: PreferredSize(preferredSize: Size.fromHeight(80), child: TextField(
           decoration: InputDecoration(
             labelText: "Search",
             border: OutlineInputBorder(
               borderRadius: BorderRadius.all(Radius.circular(15)),
             ),
           ),
         ),),
           backgroundColor: Colors.white,
          title:Text('Categories',
            style: TextStyle(
              color:Color(0xffFF5E00),
              fontSize: 24,
              fontWeight: FontWeight.bold)),),

                
               
            body:GridView.builder(
              itemCount: labels.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
                itemBuilder: (context, index) =>CategoryItem(label: labels[index], bgColor: colors[index], image: images[index]) ,

            ),

    );
  }
}
