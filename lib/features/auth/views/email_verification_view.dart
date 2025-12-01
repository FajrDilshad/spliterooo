import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class EmailVerificationView extends StatelessWidget {
  EmailVerificationView({Key? key}) : super(key: key);
  final AuthController _auth = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verify Email')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          const Text('Please verify your email. Check inbox for verification link.'),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: _auth.sendVerification, child: const Text('Resend Email')),
          const SizedBox(height: 8),
          ElevatedButton(onPressed: () async { await _auth.reloadUser(); }, child: const Text('I have verified')),
          const SizedBox(height: 8),
          ElevatedButton(onPressed: _auth.logout, child: const Text('Logout')),
        ]),
      ),
    );
  }
}
