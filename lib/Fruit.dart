import 'package:flutter/material.dart';
import 'package:shopping_app/Counter.dart';
class FruitItem extends StatelessWidget {
  const FruitItem({super.key, required this.name, required this.image, required this.price});


  final String name;
  final String price;
  final String image;
  @override
  Widget build(BuildContext context) {
    return
       Dismissible(
         background: Container(
           alignment: Alignment.centerRight,
           color: Colors.red,
           child: Icon(Icons.delete,color: Colors.white,),
         ),
         key: UniqueKey(),
         child: Column(
           children: [
             Row(
              children: [
                Expanded(
                  child: Image.asset(image,
                  ),
                ),

                Expanded(
                  flex: 4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [

                      Text(name,
                       style: TextStyle(
                         fontSize:18 ,
                        fontWeight: FontWeight.bold,
                           color:Color(0xff6D3805),
                       ),),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Counter(),
                          Text(price,
                          style: TextStyle(fontSize:12,
                            color:Color(0xff6D3805),
                          ),
                          )
                        ],
                      )
                    ],
                  ),
                )
              ],
                   ),
             Divider()
           ],
         ),
       )
     ;
  }
}
