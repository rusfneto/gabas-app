import 'package:appgaba/core/services/auth_service.dart';
import 'package:get/get.dart';

class UserDashboardController extends GetxController {

  final AuthService _authService = Get.find<AuthService>();

  void logout() async{
    await _authService.signOut();
    Get.offAllNamed('/');
  }

}