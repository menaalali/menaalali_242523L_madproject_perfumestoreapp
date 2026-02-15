import 'package:flutter/material.dart';
import 'loginpage.dart';

class MyDrawer extends StatelessWidget {
  final Function onTap;
  const MyDrawer({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.8,
      child: Drawer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color:  Color.fromARGB(255, 190, 107, 135),),
              child: Padding(
                padding: EdgeInsets.all(6),
                child:Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      width:60,
                      height:60,                      
                      child:CircleAvatar(
                      backgroundImage: AssetImage('images/guest.jpg'),
                      ),
                    ),
                    SizedBox(height: 15,),
                    Text('menaal',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color:Colors.white),
                    ),
                    SizedBox(height: 3,),
                    Text('menaal1@gmail.com',
                    style: TextStyle(
                      color:Colors.white,
                      fontSize: 12,),
                    ),
                  ],
                ),

              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () => onTap(context, 0, 'Home'),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              onTap: () => onTap(context, 1, 'Profile'),
              
            ),
            ListTile(
              leading: const Icon(Icons.question_mark),
              title: const Text('About'),
              onTap: () => onTap(context, 2, 'About'),
            ),

             ListTile(
              leading: const Icon(Icons.exit_to_app),
              title: const Text('Logout'),
              onTap:() {
                Navigator.pop(context);
                Navigator.pushAndRemoveUntil(context, 
                MaterialPageRoute(builder:(context) => const LoginPage(),), (route) => false);
              },
            ),
          ], 
        ),
      ),
    );
  }
}