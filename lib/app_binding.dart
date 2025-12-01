import 'package:get/get.dart';
import 'core/services/auth_service.dart';
import 'features/auth/controllers/auth_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthService>(() => AuthService());
    Get.put<AuthController>(AuthController());
  }
}
