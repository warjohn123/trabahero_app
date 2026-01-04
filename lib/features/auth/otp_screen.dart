import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:trabahero_app/core/widgets/primary_button.dart';

class OtpScreen extends StatefulWidget {
  final String phone;

  const OtpScreen({super.key, required this.phone});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _otpController = TextEditingController();

  void _verifyOtp() async {
    final otp = _otpController.text;

    if (otp.length != 6) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Invalid OTP')));
      return;
    }

    // TODO: Verify OTP via backend / Firebase
    // await verifyOtp(widget.phone, otp);

    context.go('/jobs'); // success
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Image.asset(
          'assets/images/trabahero.png',
          height: 100,
          fit: BoxFit.contain,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text('Code sent to ${widget.phone}'),
            const SizedBox(height: 16),
            TextField(
              controller: _otpController,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: const InputDecoration(labelText: 'OTP Code'),
            ),
            const SizedBox(height: 24),
            PrimaryButton(label: 'Verify', onPressed: _verifyOtp),
          ],
        ),
      ),
    );
  }
}
