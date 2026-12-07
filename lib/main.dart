import 'package:chating/screens/chat_screen.dart';
import 'package:chating/screens/login_screen.dart';
import 'package:chating/screens/otp_screen.dart';
import 'package:chating/screens/register_screen.dart';
import 'package:chating/screens/welcome_screen.dart';

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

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
      title: 'Chating App',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
      ),

      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),

        builder: (context, snapshot) {

          // Waiting for Firebase
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }

          // User is logged in
          if (snapshot.hasData) {
            return const ChatScreen();
          }

          // User is not logged in
          return WelcomeScreen();
        },
      ),

      routes: {
        "welcome_screen": (context) => WelcomeScreen(),
        "login_screen": (context) => LoginScreen(),
        "register_screen": (context) => RegisterScreen(),
        //"otp_screen": (context) => OtpScreen(),
        "chat_screen": (context) => ChatScreen(),
      },
    );
  }
}