import 'package:appgaba/core/features/admin/admin_dashboard_controller.dart';
import 'package:appgaba/core/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdminDashboardPage extends GetView<AdminDashboardController> {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              controller.logout();
            },
          ),
        ],
      ),
      body: const Center(
        child: Text('Bem-vindo, Admin!', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
