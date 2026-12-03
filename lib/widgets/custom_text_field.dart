import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    required this.hintText,
    required this.validetor,
   //required this.onChanged,
   required this.controller,
   required this.obscureText,

  });
  final FormFieldValidator<String> validetor;
  //final ValueChanged<String>? onChanged;
  final TextEditingController? controller;
  final bool obscureText;

  final String hintText;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _isPasswordObscured = true;
  @override
  void initState() {
    super.initState();
    _isPasswordObscured = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: _isPasswordObscured,
      
      enabled: true,
      //onChanged: onChanged,
      validator: widget.validetor,
      controller: widget.controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
          focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
         focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.orange),
        ),
        hintText: widget.hintText,
       suffixIcon: widget.obscureText
    ? IconButton(
        icon: Icon(
          _isPasswordObscured
              ? Icons.visibility_off
              : Icons.visibility,
        ),
        onPressed: () {
          setState(() {
            _isPasswordObscured = !_isPasswordObscured;
          });
        },
      )
    : null,
      ),
    );
  }
}