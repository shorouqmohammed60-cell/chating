import 'package:chating/services/auth_service.dart';
import 'package:chating/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {

  void showMessage(String message, Color color) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );
}
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  final AuthService _authService = AuthService();
  @override
  void initState() {
    super.initState();

   
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 2),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset('assets/images/chat_icon.jpg'),
                  const SizedBox(height: 40),
                  CustomTextField(
                    obscureText: false,
                    controller: _emailController,
                    // onChanged: (text) {
                    //   print(
                    //     'First text field: $text (${text.characters.length})',
                    //   );
                    // },
                    validetor: (value) {
                      if (value == null || value.isEmpty) {
                        return 'please enter your mail';
                      }
                      if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value.trim())) {
                    return 'Invalid email format';
                  }

                  return null;
                
                    },
                    hintText: "Enter Your Email",
                  ),
                  const SizedBox(height: 10),
                  CustomTextField(
                    obscureText: true,
                    controller: _passwordController,
                    // onChanged: (text) {
                    //   print(
                    //     'First text field: $text (${text.characters.length})',
                    //   );
                    // },
                    validetor: (value) {
                      if (value == null || value.isEmpty) {
                        return 'please enter your password';
                      }
                    },
                    hintText: "Enter Your password",
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {if (_formKey.currentState!.validate()){
                        _authService.signUp(email: _emailController.text, password: _passwordController.text).then((V){
                          if(V!=null){
                            Navigator.pushNamed(context, "chat_screen");
                          }
                        });
                        // Navigator.pushNamed(context, "chat_screen");
                      }
                       
                    },

                    style: const ButtonStyle(
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                      ),
                      padding: WidgetStatePropertyAll<EdgeInsetsGeometry?>(
                        EdgeInsets.symmetric(horizontal: 100, vertical: 10),
                      ),
                      backgroundColor: WidgetStatePropertyAll(Colors.blue),
                    ),
                    child: const Text('Register', style: TextStyle(fontSize: 20)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
