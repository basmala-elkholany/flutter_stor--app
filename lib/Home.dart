import 'package:flutter/material.dart';

import 'CategoryItem.dart';
class Home extends StatelessWidget {
   Home({super.key});
  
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

      body: Column(
            children: [
              SizedBox(height: 20),
              Image.asset(
                "assets/images/dish1.png",
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Text("Categories"),
                  Text("See All" ,style: TextStyle(color: Colors.deepPurple),),
                ],
              ),
              SizedBox(height: 20),
                SizedBox(
                  height: 150,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: labels.length,
                    itemBuilder: (cotext,index){
                     return CategoryItem(
                       label: labels[index],
                       bgColor: colors[index],
                       image: images[index],
                     );
                    }
                  ),
                ),

            ],
      ),
          );
        }
}
        




