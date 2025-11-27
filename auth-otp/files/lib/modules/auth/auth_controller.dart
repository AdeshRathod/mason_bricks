import 'package:get/get.dart';
import '../../core/api/api_client.dart';
import '../../routes/app_routes.dart';

class AuthController extends GetxController {
  final ApiClient apiClient = Get.find();
  var loading = false.obs;
  Future<void> loginWithOtp(String phone, String otp) async {
    loading.value = true;
    try {
      // in devMock, any values accepted
      await apiClient.login(phone, otp);
      Get.offAllNamed(Routes.HOME);
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      loading.value = false;
    }
  }
}
