import 'package:appgaba/core/features/ui/user_dashboard_controller.dart';
import 'package:get/get.dart';

class UserDashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => UserDashboardController());
  }

}