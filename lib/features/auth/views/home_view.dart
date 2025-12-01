import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import 'change_password_view.dart';

class HomeView extends StatelessWidget {
  HomeView({Key? key}) : super(key: key);
  final AuthController _auth = Get.find();

  @override
  Widget build(BuildContext context) {
    final user = _auth.firebaseUser.value;
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
        Text('Welcome ${user?.email ?? ''}'),
        const SizedBox(height: 12),
        ElevatedButton(onPressed: _auth.logout, child: const Text('Logout')),
        const SizedBox(height: 8),
        ElevatedButton(onPressed: () => Get.to(() => ChangePasswordView()), child: const Text('Change Password')),
      ])),
    );
  }
}
