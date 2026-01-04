import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:trabahero_app/core/widgets/primary_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  void _sendOtp() {
    if (_formKey.currentState!.validate()) {
      final phone = _phoneController.text;

      // TODO: Call API / Firebase to send OTP
      // await sendOtp(phone);

      context.push('/otp', extra: phone);
    }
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
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 24),

          Text(
            'Welcome Back!',
            style: Theme.of(context).textTheme.headlineMedium,
          ),

          const SizedBox(height: 12),

          Text(
            'Login with your phone number to continue.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 30),
          Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Phone Number',
                    hintText: '09XXXXXXXXX',
                  ),
                  validator: (value) {
                    if (value == null || value.length < 10) {
                      return 'Enter a valid phone number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                PrimaryButton(label: 'Send OTP', onPressed: _sendOtp),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
