import 'package:flutter/material.dart';
import 'package:mad_project/user_information.dart';
import 'homepage.dart';
import 'registerpage.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final EmailController = TextEditingController();
  final PwdController = TextEditingController();

  void LoginUser(BuildContext context){

    if(EmailController.text == StoreUsers.email &&
       PwdController.text == StoreUsers.password){

      Navigator.pushReplacement(context, MaterialPageRoute(builder:(context) => Homepage()),
      );
    }
    else{
      ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Invalid login')),
     );
   }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('LoginPage'),
      backgroundColor: Color.fromARGB(255, 213, 128, 156),),
       backgroundColor: Color.fromARGB(255, 255, 218, 234),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              //Image
              SizedBox(
                height: 200,
                child: Image.asset('images/perfumehub_logo.jpg'),
              ),
      
              //TFs
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: EmailController,
                  decoration: const InputDecoration(
                    hintText: 'Email ID',
                    hintStyle: TextStyle(
                        fontWeight: FontWeight.w300, color: Color.fromARGB(255, 213, 128, 156)),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 180, 100, 126),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white),
                    ),
                    contentPadding: EdgeInsets.all(20),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: TextField(
                  controller: PwdController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    hintText: 'Password',
                    hintStyle: TextStyle(
                        fontWeight: FontWeight.w300, color:Color.fromARGB(255, 213, 128, 156)),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 180, 100, 126),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white),
                    ),
                    contentPadding: EdgeInsets.all(20),
                  ),
                ),
              ),
      
              //ElevatedButton
              ElevatedButton(
                onPressed:() => LoginUser(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 166, 101, 122),
                  foregroundColor: Colors.white,
                  elevation: 5,
                ),
                child: const Text('Login'),
              ),
              TextButton(
                onPressed:(){
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => RegisterPage()),
                    );
                }, 
                style: TextButton.styleFrom(
                  foregroundColor:  Color.fromARGB(255, 227, 165, 191),
                ),
                child: Text("Don't have an account? Register here",
                style: TextStyle(fontWeight: FontWeight.w600)),
                )
            ],
          ),
        ),
      ),
    );
  }
}
