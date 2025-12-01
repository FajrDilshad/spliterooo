import 'package:get/get.dart';
import '../../../core/services/auth_service.dart';
import '../controllers/auth_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    // AuthService should already be lazily put in AppBinding
    if (!Get.isRegistered<AuthService>()) {
      Get.lazyPut<AuthService>(() => AuthService());
    }
    // Put AuthController
    Get.put<AuthController>(AuthController());
  }
}
