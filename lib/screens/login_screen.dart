import 'package:chating/services/auth_error_handler.dart';
import 'package:chating/services/auth_service.dart';
import 'package:chating/widgets/custom_snackbar.dart';
import 'package:chating/widgets/custom_text_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isLoading = false;

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final AuthService _authService = AuthService();

  final passwordRegex = RegExp(
    r'^[a-zA-Z0-9]{8,}$',
  );

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(),
        body: Form(
          key: _formKey,
          child: Stack(
            children: [
              Center(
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
                        validator: (value) {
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
                       
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'please enter your password';
                          }
                          if (!passwordRegex.hasMatch(value)) {
                  return 'Password must contain at least 8 characters and numbers, ';
                       
                  
                }
                      return null;
                      
                        },
                        hintText: "Enter Your password",
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: _isLoading ? null : () async {
              if (_formKey.currentState!.validate()) {
                      setState(() => _isLoading = true);
                try {
                  User? user = await _authService.login(
                      email: _emailController.text.trim(),
                      password: _passwordController.text,
                  );
                      
                  if (!mounted) return;
                      
                  if (user != null) {
                      CustomSnackbar.show(context, message:'Login successful!', color: Colors.green);
                      
                      Navigator.pushNamed(context, "chat_screen");
                  } else {
                      CustomSnackbar.show(context, message:'Invalid email or password', color: Colors.red);
                  }
                      
                } on FirebaseAuthException catch (e) {
                  if (!mounted) return;
                      
                  CustomSnackbar.show(context, message:AuthErrorHandler.getErrorMessage(e.toString()), color: Colors.red);
                } catch (e) {
                  if (!mounted) return;
                      
                  CustomSnackbar.show(context, message:AuthErrorHandler.getErrorMessage(e.toString()), color: Colors.red);
                } finally {
                  if (mounted) {
                    setState(() => _isLoading = false);
                  }
                }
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
                        child: const Text('Log In', style: TextStyle(fontSize: 20)),
                      ),
                    ],
                  ),
                ),
              ),
              if (_isLoading)
                const Positioned.fill(
                  child: ColoredBox(
                    color: Color(0x66000000),
                    child: Center(child: CircularProgressIndicator(color: Colors.blue)),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
