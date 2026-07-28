import 'package:flutter/material.dart';
import 'package:shopping_app/Profile_item.dart';


class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isSwitchChanged=true ;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: Icon(Icons.arrow_forward_ios_rounded),
        title:Text('Profile',
          style:TextStyle(
            fontSize: 24,
            fontWeight:FontWeight.bold,
            color: Color(0xffFF5E00),

          )

          )
        ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ProfileItem(
            title:'Edit Profile',
            icon: Icons.people ,
          ),
          ProfileItem(
            title:'Change Password',
            icon:Icons.key,
          ),
          ProfileItem(
            title:'Change Password',
            icon:Icons.key,
          ),
          ProfileItem(
            title:'MY Cards',
            icon:Icons.wallet,
          ),
          SizedBox(height:25,),


          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
             child: Text('App Settings',
            style:TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color:Color(0xffFF5E00),
            ),),
          ),
        SwitchListTile(
          activeTrackColor: Color(0xffFF5E00),
          secondary: Icon(Icons.notifications,
          color:Color(0xff804F1E),
            size:35,
          ),
          value: isSwitchChanged,
          onChanged:(value) {
            setState(() {
              isSwitchChanged = value;
            });
        },
         title: Text('Notifications',
         style: TextStyle(
           fontSize: 24,
           fontWeight:FontWeight.bold,
           color: Color(0xffFF5E00),
         ),),
         ),
        ListTile(
          leading: Icon(
            Icons.language,
            color: Color(0xff804F1E),
            size: 35,
          ),

          title: Text(
            'Language',
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xff804f1E)

            ),),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('English',
              style: TextStyle(
                fontSize: 16,
                color:Color(0xff804f1E),
              ),),
              SizedBox(width: 8,)
            ],
          ),

        ),
        ],
      ),
    );
  }
}
