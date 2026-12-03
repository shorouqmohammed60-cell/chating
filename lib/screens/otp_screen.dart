import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
    @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  final TextEditingController otpController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('OTP Verification'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              'Enter Verification Code',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Pinput(
              length: 6,
              controller: otpController,
              onCompleted: (pin) {
                print(pin);
              },
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                String otp = otpController.text;
                print(otp);
              },
              child: const Text('Verify'),
            ),
          ],
        ),
      ),
    );
  }


}