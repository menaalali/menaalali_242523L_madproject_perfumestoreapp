import 'package:flutter/material.dart';
import 'package:mad_project/user_information.dart';


class RegisterPage extends StatelessWidget {
   RegisterPage({super.key});

  final UsernameController = TextEditingController();
  final EmailController = TextEditingController();
  final PwdController = TextEditingController();
  final ConfirmPwdController = TextEditingController();

  void RegisterUser(BuildContext context){

    if(PwdController.text != ConfirmPwdController.text){
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password does not match')),
      );
      return;
    }

    StoreUsers.email = EmailController.text;
    StoreUsers.password = PwdController.text;
    Navigator.pop(context);

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Register Page'),
      backgroundColor: Color.fromARGB(255, 213, 128, 156),),
      backgroundColor: Color.fromARGB(255, 255, 218, 234),
      body:Padding(
        padding: const EdgeInsets.all(3),
        child:Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
               height: 90,
                    width: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: const DecorationImage(
                        image: AssetImage('images/guest.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
            ),

            TextField(
                  controller: UsernameController,
                  decoration: const InputDecoration(
                    labelText: 'Username',
                    labelStyle: TextStyle(
                      color: Color.fromARGB(255, 107, 58, 74),
                    ),
                    hintText: 'Username',
                    hintStyle: TextStyle(
                        fontWeight: FontWeight.w300, color:Color.fromARGB(255, 213, 128, 156)),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 180, 100, 126),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color.fromARGB(255, 180, 100, 126)),
                    ),
                    contentPadding: EdgeInsets.all(20),
                  ),
                ),
          const Padding(padding: EdgeInsets.all(2)),

            TextField(
                  controller: EmailController,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    labelStyle: TextStyle(
                      color: Color.fromARGB(255, 107, 58, 74)
                    ),
                    hintText: 'Email ID',
                    hintStyle: TextStyle(
                        fontWeight: FontWeight.w300, color:Color.fromARGB(255, 213, 128, 156)),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 180, 100, 126),
                      ),
                    ),
                
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color.fromARGB(255, 180, 100, 126)),
                    ),
                    contentPadding: EdgeInsets.all(20),
                  ),
                ),
                const Padding(padding: EdgeInsets.all(2)),
              

                      TextField(
                  controller: PwdController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    labelStyle: TextStyle(
                      color: Color.fromARGB(255, 107, 58, 74)
                    ),
                    hintText: 'Password',
                    hintStyle: TextStyle(
                        fontWeight: FontWeight.w300, color:Color.fromARGB(255, 213, 128, 156)),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 180, 100, 126),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color:Color.fromARGB(255, 180, 100, 126)),
                    ),
                    contentPadding: EdgeInsets.all(20),
                  ),
                ),
                const Padding(padding: EdgeInsets.all(2)),

                      TextField(
                  controller: ConfirmPwdController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Confirm Password',
                    labelStyle: TextStyle(
                      color: Color.fromARGB(255, 107, 58, 74)
                    ),
                    hintText: 'Password',
                    hintStyle: TextStyle(
                        fontWeight: FontWeight.w300, color:Color.fromARGB(255, 213, 128, 156)),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 180, 100, 126),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color.fromARGB(255, 180, 100, 126)),
                    ),
                    contentPadding: EdgeInsets.all(20),
                  ),
                ),
                const Padding(padding: EdgeInsets.all(2)),

                ElevatedButton(
                  onPressed:() => RegisterUser(context),
                  style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 166, 101, 122),
                  foregroundColor: Colors.white,
                  elevation: 5,
                ),
                  child: Text('Register'),
                  ),
                  TextButton(
                onPressed:(){
                  Navigator.pop(context);
                }, 
                style: TextButton.styleFrom(
                  foregroundColor:  Color.fromARGB(255, 227, 165, 191),
                ),
                child: Text("Have an account? Login here",
                style: TextStyle(fontWeight: FontWeight.w600),
                ),
                ),

          ],
          ),
      ),
      
    );
  }
}