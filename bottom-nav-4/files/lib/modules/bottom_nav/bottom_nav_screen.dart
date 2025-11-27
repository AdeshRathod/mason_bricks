import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'bottom_nav_controller.dart';
class BottomNavScreen extends GetView<BottomNavController> {
  const BottomNavScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<BottomNavController>();
    final pages = [const Center(child: Text('Home')), const Center(child: Text('Search')), const Center(child: Text('Orders')), const Center(child: Text('Profile'))];
    return Scaffold(
      body: Obx(() => pages[ctrl.index.value]),
      bottomNavigationBar: Obx(() => BottomNavigationBar(
        currentIndex: ctrl.index.value,
        onTap: ctrl.changeTab,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Orders'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      )),
    );
  }
}
