import 'package:flutter/material.dart';
class Counter extends StatefulWidget {
  const Counter ({super.key});


  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
int counter=0;

  @override
  Widget build(BuildContext context) {

    return Container(
    width: 100,
    //   height: 10,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(30)
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height:30
,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: GestureDetector(
                onTap: (){
                  setState(() {
                    counter++;
                  });

            },
              child: Icon(Icons.add),
            ) ,
          ),

          Text('$counter'),

       Container(
               height: 30,
               decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        ),
        child: GestureDetector(
        onTap: (){
          setState(() {
            if(counter>0){
            counter -- ;}
          });
        },
          child: Icon(Icons.remove),
        ),
        ),

        ],
      ),



    );
  }
}
