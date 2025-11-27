import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'onboarding_controller.dart';

class OnboardingScreen extends GetView<OnboardingController> {
  const OnboardingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<OnboardingController>();
    return Scaffold(
      appBar: AppBar(actions: [TextButton(onPressed: ctrl.skip, child: const Text('Skip'))]),
      body: Obx(() => Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
        Text('Onboarding step \${ctrl.currentPage.value + 1}'),
        ElevatedButton(onPressed: ctrl.next, child: const Text('Next'))
      ]))),
    );
  }
}
