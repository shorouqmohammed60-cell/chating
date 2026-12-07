
import 'package:chating/services/auth_service.dart';
import 'package:chating/widgets/custom_text_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  final AuthService _authService = AuthService();

  bool _isLoading = false;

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

  Future<void> register() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      User? user = await _authService.signUp(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      if (!mounted) return;

      if (user != null) {
        showMessage(
          'Account created successfully!',
          Colors.green,
        );

        Navigator.pushNamedAndRemoveUntil(
          context,
          'chat_screen',
          (route) => false,
        );
      }
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      showMessage(
        e.message ?? 'Registration failed',
        Colors.red,
      );
    } catch (e) {
      if (!mounted) return;

      showMessage(
        'Something went wrong',
        Colors.red,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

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

          child: Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 2,
                ),

                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    Image.asset('assets/images/chat_icon.jpg'),

                    const SizedBox(height: 40),

                    // Email
                    CustomTextField(
                      obscureText: false,
                      controller: _emailController,
                      hintText: 'Enter Your Email',

                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }

                        if (!RegExp(
                          r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                        ).hasMatch(value.trim())) {
                          return 'Invalid email format';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 10),

                    // Password
                    CustomTextField(
                      obscureText: true,
                      controller: _passwordController,
                      hintText: 'Enter Your Password',

                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }

                        if (value.length < 6) {
                          return 'Password must be at least 6 characters';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    // Register Button
                    ElevatedButton(
                      onPressed: _isLoading ? null : register,

                      style: const ButtonStyle(
                        shape: WidgetStatePropertyAll(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                        ),

                        padding: WidgetStatePropertyAll(
                          EdgeInsets.symmetric(
                            horizontal: 100,
                            vertical: 10,
                          ),
                        ),

                        backgroundColor: WidgetStatePropertyAll(
                          Colors.blue,
                        ),
                      ),

                      child: _isLoading
                          ? const CircularProgressIndicator(
                              color: Colors.white,
                            )
                          : const Text(
                              'Register',
                              style: TextStyle(fontSize: 20),
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
