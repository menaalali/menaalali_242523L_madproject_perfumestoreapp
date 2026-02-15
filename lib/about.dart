import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';



class About extends StatelessWidget {
  const About({super.key});

  @override
  Widget build(BuildContext context) {
      return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 218, 234),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children:[
           Padding(
            padding:EdgeInsets.all(10),
            child: Text(
              'About Us',
              style:TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color:  Color.fromARGB(255, 107, 58, 74),
              ),
            ),
          ),

          Card(
            child:ListTile(
              leading: Icon(Icons.apps),
              title:Text('Application'),
              subtitle: Text(
                'This mobile application allows users to view and purchase'
                ' various perfumes based on search and are able to filter'
                ' to display perfume listings of their choice. It also allows'
                ' users to know more about the company and give us feedback on'
                ' how we can improve our services'
              ),

            ),
          ),
           
           Card(
            child:ListTile(
              leading: Icon(Icons.person),
              title:Text('App Developer'),
              subtitle: Text(
                'The application is developed by Menaal Ali,'
                ' as part of a mobile app development project'
              ),

            ),
          ),

          Card(
            child:ListTile(
              leading: Icon(Icons.business),
              title:Text('Company'),
              subtitle: Text(
                'Developed by MAD Technologies'
              ),
            ),
          ),
          
          Padding(
            padding:EdgeInsets.all(10),
            child: Text(
              'Contact Information',
              style:TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color:  Color.fromARGB(255, 107, 58, 74),
              ),
            ),
          ),

           Card(
            child:ListTile(
              leading: Icon(Icons.phone),
                onTap: () async {
                await launchUrl(Uri.parse("tel:12345678"));
              },
              title:Text('Phone'),
              subtitle: Text(
                '1234 5678'
              ),
            ),
          ),

           Card(
            child:ListTile(
              leading: Icon(Icons.email),
              onTap: () async {
                await launchUrl(Uri.parse("mailto:MadTechnologies@gmail.com"));
              },
              title:Text('Email'),
              subtitle: Text(
                'MadTechnologies@gmail.com'
              ),
            ),
          ),
        ]
      ),
      );
      
  }
}