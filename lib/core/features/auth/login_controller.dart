import 'package:appgaba/core/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LoginController extends GetxController {

  final AuthService _authService = Get.find<AuthService>();
  final GetStorage _getStorage = Get.find<GetStorage>();
  final TextEditingController emailController = TextEditingController(text: "admin@test.com");
  final TextEditingController passwordController = TextEditingController(text: "123456");

  @override
  void onInit() async {
    super.onInit();
    String? token = _getStorage.read("token");
    if(token != null) {
      Get.dialog(const Center(child: CircularProgressIndicator()), barrierDismissible: false);
      verificarCredenciais(token);
    }
  }

  void login() async {
    Get.dialog(const Center(child: CircularProgressIndicator()), barrierDismissible: false);

    final userCredential = await _authService.signInWithEmail(
      emailController.text.trim(),
      passwordController.text.trim(),
    );

    Get.back();

    if (userCredential != null && userCredential.user != null) {
      verificarCredenciais(userCredential.user!.uid);
    } else {
      Get.snackbar(
        'Erro de Login',
        'Email ou senha inválidos.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }

  }

  void verificarCredenciais(token) async {
    final role = await _authService.getUserRole(token);

    //armazenar token
    _getStorage.write("token", token);

    if (role == 'Admin') {
      Get.offAllNamed("/admdashboard");
    } else if (role == 'User') {
      Get.offAllNamed("/userdashboard");
    } else {
      Get.snackbar(
        'Erro de Permissão',
        'Seu usuário não tem um perfil definido. Contate o administrador.',
        snackPosition: SnackPosition.BOTTOM,
      );
      await _authService.signOut();
    }
  }
}