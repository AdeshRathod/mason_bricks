import 'package:get/get.dart';
import '../../routes/app_routes.dart';

class OnboardingController extends GetxController {
  var currentPage = 0.obs;
  final totalPages = 2;

  void skip() { Get.offAllNamed(Routes.AUTH); }
  void next() {
    if (currentPage.value < totalPages - 1) currentPage.value++; else skip();
  }
}
