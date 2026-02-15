
import 'package:flutter/material.dart';
import 'package:mad_project/about.dart';
import 'package:mad_project/loginpage.dart';
import 'homepage_drawer.dart';
import 'home.dart';
import 'profile.dart';


class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  String title = 'Home';
  int index = 0;
  List<Widget>list = [const Home(), const Profile(), const About(), const LoginPage()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: Color.fromARGB(255, 254, 231, 241),
      appBar: AppBar(
         backgroundColor: Color.fromARGB(255, 213, 128, 156),
        title: Text(title),
      ),
      body:list[index],
        drawer: MyDrawer(onTap:(context, i, txt){
          setState(() { index = i;
          title = txt;
          Navigator.pop(context);
          
          });
        }
      ),
    );
  }
}