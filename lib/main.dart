import 'package:chating/screens/chat_screen.dart';
import 'package:chating/screens/login_screen.dart';
import 'package:chating/screens/register_screen.dart';
import 'package:chating/screens/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute:"welcome_screen",
      routes: {
        "welcome_screen" : (context) => WelcomeScreen(),
        "login_screen" : (context) => LoginScreen(),
        "register_screen" : (context) => RegisterScreen(),
        "chat_screen" : (context) => ChatScreen(),
      },
      home: WelcomeScreen(),
    );
  }
}