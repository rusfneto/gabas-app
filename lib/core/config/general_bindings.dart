import 'package:appgaba/core/services/auth_service.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class GeneralBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(GetStorage("GABAS"), permanent: true);
    Get.lazyPut(() => AuthService());
  }
}