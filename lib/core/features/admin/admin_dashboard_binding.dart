import 'package:appgaba/core/features/admin/admin_dashboard_controller.dart';
import 'package:appgaba/core/services/auth_service.dart';
import 'package:get/get.dart';

class AdminDashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AuthService());
    Get.lazyPut(() => AdminDashboardController());
  }

}