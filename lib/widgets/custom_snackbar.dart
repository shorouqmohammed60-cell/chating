import 'package:flutter/material.dart';

class CustomSnackbar {
  const CustomSnackbar._();

  static void show(
    BuildContext context,
   {
    required String message, 
   required Color color ,
  }) {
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
}