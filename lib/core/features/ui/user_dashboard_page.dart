import 'package:appgaba/core/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth/login_page.dart';

class UserDashboardPage extends StatelessWidget {
  const UserDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthService authService = AuthService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('User Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authService.signOut();
              Get.offAll(() => LoginPage());
            },
          ),
        ],
      ),
      body: const Center(
        child: Text('Bem-vindo, Usuário!', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
