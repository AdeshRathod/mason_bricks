import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'auth_controller.dart';

class AuthScreen extends GetView<AuthController> {
  const AuthScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final phoneCtrl = TextEditingController();
    final otpCtrl = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: const Text('OTP Sign in')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          TextField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'Phone')),
          TextField(controller: otpCtrl, decoration: const InputDecoration(labelText: 'OTP')),
          const SizedBox(height: 16),
          Obx(() => ElevatedButton(
            onPressed: controller.loading.value ? null : () => controller.loginWithOtp(phoneCtrl.text.trim(), otpCtrl.text.trim()),
            child: controller.loading.value ? const CircularProgressIndicator() : const Text('Login with OTP'),
          ))
        ]),
      ),
    );
  }
}
