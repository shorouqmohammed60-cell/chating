
// import 'package:chating/services/auth_service.dart';
// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:pinput/pinput.dart';

// class OtpScreen extends StatefulWidget {
//   const OtpScreen({super.key});

//   @override
//   State<OtpScreen> createState() => _OtpScreenState();
// }

// class _OtpScreenState extends State<OtpScreen> {
//   final TextEditingController otpController =
//       TextEditingController();

//   final AuthService _authService = AuthService();

//   bool _isLoading = false;

//   void showMessage(String message, Color color) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: color,
//         behavior: SnackBarBehavior.floating,
//       ),
//     );
//   }

//   Future<void> verifyOtp() async {
//     if (otpController.text.length != 6) {
//       showMessage('Please enter the 6-digit code', Colors.red);
//       return;
//     }

//     setState(() {
//       _isLoading = true;
//     });

//     try {
//       // Get verificationId from RegisterScreen
//       final args =
//           ModalRoute.of(context)!.settings.arguments
//               as Map<String, dynamic>;

//       final String verificationId =
//           args['verificationId'];

//       // Verify OTP and link phone to current account
//       User? user = await _authService.verifyOtpAndLinkPhone(
//         verificationId: verificationId,
//         smsCode: otpController.text.trim(),
//       );

//       if (user != null && mounted) {
//         showMessage('Phone verified successfully!', Colors.green);

//         Navigator.pushNamedAndRemoveUntil(
//           context,
//           'chat_screen',
//           (route) => false,
//         );
//       }
//     } on FirebaseAuthException catch (e) {
//       if (mounted) {
//         showMessage(
//           e.message ?? 'Invalid verification code',
//           Colors.red,
//         );
//       }
//     } catch (e) {
//       if (mounted) {
//         showMessage(e.toString(), Colors.red);
//       }
//     } finally {
//       if (mounted) {
//         setState(() {
//           _isLoading = false;
//         });
//       }
//     }
//   }

//   @override
//   void dispose() {
//     otpController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('OTP Verification'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Text(
//               'Enter Verification Code',
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),

//             const SizedBox(height: 20),

//             Pinput(
//               length: 6,
//               controller: otpController,
//               onCompleted: (pin) {
//                 verifyOtp();
//               },
//             ),

//             const SizedBox(height: 30),

//             ElevatedButton(
//               onPressed: _isLoading ? null : verifyOtp,
//               child: _isLoading
//                   ? const CircularProgressIndicator()
//                   : const Text('Verify'),
                  
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
