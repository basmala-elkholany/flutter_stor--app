import 'package:flutter/material.dart';
class Screen extends StatelessWidget {
  const Screen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: Colors.white,
      body :Center (
        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children:[

            Image.asset('assets/images/image1.png',
            width :375 ,
            height:377 ,
            ),


          ],
        ),

      ),
    );
  }

}