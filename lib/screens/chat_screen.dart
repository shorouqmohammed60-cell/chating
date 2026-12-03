import 'package:chating/services/auth_service.dart';
import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            color: Colors.white,
            onPressed: () {
             Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          ),
          actions: [
            IconButton(
              onPressed: () {
              _authService.logout();
              
              },
              icon: const Icon(Icons.logout, color: Colors.white),
            ),
          ],
          backgroundColor: Colors.orange,
          title: const Text("Chat Screen",style: TextStyle(color: Colors.white,fontSize: 23),),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Column(
             
              children: [
                Row(
                  children: [
                    //shrinkWrap: true,

                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const IconButton(
                        onPressed: null,
                        icon: Icon(Icons.send_rounded),
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 10),

                         Expanded(
                           child: TextFormField(autocorrect: true,
                                           keyboardType: TextInputType.text,
                                           decoration: const InputDecoration(
                                             hintText: "Enter your message",
                                             border: OutlineInputBorder(
                                               borderRadius: BorderRadius.all(Radius.circular(30)),
                                             ),
                                           ),
                                           ),
                         ),
                   
                  ],
                ),
           
              ],
            ),
          ),
        ),
      ),
    );
  }
}