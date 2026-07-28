import 'package:flutter/material.dart';
import 'package:shopping_app/CategoryItem.dart';
class Home2 extends StatelessWidget {
  Home2({super.key});

  List<String>labels=['Fruits',
    'vegtables',
    'Meat',
    'Fish',];
  List<String>images=['fruit.png',
    'noun_pumpkin.png','Group.png','Vector.png'];
  List<int>colors=[
    0xFFFFF3c7,
    0xFFEDD0FF,
    0xFFFFD9BA,
    0xFFEDD0FF,
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body: Padding(padding: const
         EdgeInsets.all(16),
       child: Column(
         crossAxisAlignment: CrossAxisAlignment.start,
         children: [
           Image.asset("assets/images/dish1.png"),
           SizedBox(height: 20,),
           Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
           children: [
             Text("Categories",
             style: TextStyle(
               fontSize: 22,
               fontWeight: FontWeight.bold,
               color: Color(0xff6D3805),
             ),
             ),
             Text("See All",
             style: TextStyle(
               fontSize: 18,
               color:Color(0xffFF5E00),
             ),)
           ],),
           SizedBox(
             height: 150,
               child: ListView.builder(
                 scrollDirection: Axis.horizontal,
                 itemCount: labels.length,

                   itemBuilder: (context, index) {
             return CategoryItem
               (label: labels[index],
                 bgColor: colors[index],
                 image: images[index],
             );
           }
               ),

           )
         ],
       ),
       ),
    );
  }
}
