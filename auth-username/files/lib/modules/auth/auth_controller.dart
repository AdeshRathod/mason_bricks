import 'package:get/get.dart';
import '../../core/api/api_client.dart';
import '../../routes/app_routes.dart';

class AuthController extends GetxController {
  final ApiClient apiClient = Get.find();
  var loading = false.obs;

  Future<void> loginWithCredentials(String username, String password) async {
    loading.value = true;
    try {
      await apiClient.login(username, password);
      Get.offAllNamed(Routes.HOME);
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      loading.value = false;
    }
  }
}
