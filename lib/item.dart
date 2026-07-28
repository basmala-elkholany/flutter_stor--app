import 'package:flutter/material.dart';
class item extends StatelessWidget {
  const item({super.key,
    required this.image, required this.fruitName, required this.text});


final String image;
final String fruitName;
final String  text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width:185,
      margin:EdgeInsets.symmetric(horizontal: 8),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),),
        child:Column(
          children: [
            Expanded(child:Image.asset(image)),
            Text(
              fruitName,
              style: TextStyle(
                color: Colors.black,
              ),
            ),
            Text('1kg',style: TextStyle(color:Colors.grey
            ),),
            CircleAvatar(
              backgroundColor: Colors.green,
              child:Icon(Icons.add,color:Colors.white),
            )
          ],
        )

    );
  }
}
