import 'package:flutter/material.dart';
class Orderitem extends StatelessWidget {
  const Orderitem({super.key, required this.name, required this.prices, required this.statue, required this.dates});

  final String name;
  final String prices;
  final String statue;
  final String dates;


  @override
  Widget build(BuildContext context) {
    return  Row(

        children: [
          CircleAvatar(
            backgroundColor:Color(0xffF37A20) ,
            radius: 24,
            child: Icon(Icons.fax_rounded,color: Colors.white, ),

          ),


         SizedBox(width: 15,),
         Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
           Text(name,
             style: TextStyle(
               fontSize:18 ,
               fontWeight: FontWeight.bold,
               color:Color(0xff6D3805),
             ),),
           Text(statue,
           style: TextStyle(
             fontSize: 14,
             //

           ),),
           Text(
             dates,
             style: TextStyle(
               fontSize: 14,
               color: Color(0xff804F1E)
             ),
           )
         ],),

          Spacer(),
          Text(prices,
          style: TextStyle(
            fontSize: 20,
            color: Color(0xffF37A20),
            fontWeight: FontWeight.bold,
          ),),

        ],
      
    );
  }
}
