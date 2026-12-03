import 'package:flutter/material.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(),
        body: Column(
          children: [
            SizedBox(height: 50,),
            Padding(
              padding: const EdgeInsets.only(top:50,left:50,right: 50),
              child: Image.asset('assets/images/chat_icon.jpg'),
            ),
                  const SizedBox(height: 40),
            Text("Message Me",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.black54),),
            SizedBox(height: 20,),
             ElevatedButton(
                      onPressed: () {
                       
                        Navigator.pushNamed(context, "login_screen");
                      },
                      style:  ButtonStyle(
                        shape: WidgetStatePropertyAll(
  RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(8),
  ),
),
                      padding: WidgetStatePropertyAll<EdgeInsetsGeometry?>(
                    EdgeInsets.symmetric(horizontal: 105,vertical: 10),
                      ),
                      backgroundColor: WidgetStatePropertyAll(Colors.orange),
                    ),
                      child: const Text('Sign In',style: TextStyle(fontSize: 20,color:Colors.white),),
                    ),
                    SizedBox(height: 20,),
             ElevatedButton(
                      onPressed: () {
                       
                        Navigator.pushNamed(context, "register_screen");
                      },
                      style: ButtonStyle(
                        shape: WidgetStatePropertyAll(
  RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(8),
  ),
),
                      padding: WidgetStatePropertyAll<EdgeInsetsGeometry?>(
                    EdgeInsets.symmetric(horizontal: 100,vertical: 10),
                      ),
                      backgroundColor: WidgetStatePropertyAll(Colors.blue),
                    ),
                      child: const Text('Register',style: TextStyle(fontSize: 20,color:Colors.white),),
                    ),
            
            
          ],
        )
      ),
    );
  }
}