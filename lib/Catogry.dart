import 'package:flutter/material.dart';
class CategoryItem extends StatelessWidget {
  const CategoryItem({super.key, required this.label, required this.bgColor, required this.image });

  final String label;
  final int bgColor;
  final String image;
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12,
      children: [

        CircleAvatar(
          radius:40,
          backgroundColor: Color(bgColor),
          child: Image.asset(image),
        ),
        Text(label),
      ],
    );
  }
}
