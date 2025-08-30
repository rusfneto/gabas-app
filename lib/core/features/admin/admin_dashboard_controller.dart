import 'package:appgaba/core/features/admin/admin_dashboard_page.dart';
import 'package:appgaba/core/features/ui/user_dashboard_page.dart';
import 'package:appgaba/core/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdminDashboardController extends GetxController {

  final AuthService _authService = Get.find<AuthService>();

  void logout() async{
    await _authService.signOut();
    Get.offAllNamed('/');
  }

}