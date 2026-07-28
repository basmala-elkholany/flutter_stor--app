import 'package:flutter/material.dart';
    class ProfileItem extends StatelessWidget {
      const ProfileItem({super.key, required this.title, required this.icon});

      final String title;
      final IconData icon;

      @override
      Widget build(BuildContext context) {
        return ListTile(
          leading: Icon(
            icon,
          color: Color(0xff804F1E),
            size: 35,
          ),

          title: Text(
            title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xff804f1E)
          ),),
          trailing: Icon(
              Icons.arrow_forward_ios_outlined,
          size:20,
          color:Color(0xff804f1e),
          ),
        );
      }
    }
