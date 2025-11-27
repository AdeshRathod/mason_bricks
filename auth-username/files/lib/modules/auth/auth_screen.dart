import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'auth_controller.dart';

class AuthScreen extends GetView<AuthController> {
  const AuthScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final usernameCtrl = TextEditingController();
    final passwordCtrl = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: const Text('Sign in')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          TextField(controller: usernameCtrl, decoration: const InputDecoration(labelText: 'Username')),
          TextField(controller: passwordCtrl, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
          const SizedBox(height: 16),
          Obx(() => ElevatedButton(
            onPressed: controller.loading.value ? null : () => controller.loginWithCredentials(usernameCtrl.text.trim(), passwordCtrl.text.trim()),
            child: controller.loading.value ? const CircularProgressIndicator() : const Text('Login'),
          ))
        ]),
      ),
    );
  }
}
