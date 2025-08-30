import 'package:appgaba/core/features/admin/admin_dashboard_binding.dart';
import 'package:appgaba/core/features/admin/admin_dashboard_page.dart';
import 'package:appgaba/core/features/auth/login_bindings.dart';
import 'package:appgaba/core/features/auth/login_page.dart';
import 'package:appgaba/core/features/ui/user_dashboard_page.dart';
import 'package:get/get.dart';

class Routes {
  static final List<GetPage> routes = [
    GetPage(
        name: '/',
        page: () => LoginPage(),
        binding: LoginBinding()
    ),
    GetPage(
        name: '/admdashboard',
        page: () => AdminDashboardPage(),
        binding: AdminDashboardBinding()
    ),
    GetPage(
        name: '/userdashboard',
        page: () => UserDashboardPage(),
        binding: AdminDashboardBinding()
    )
  ];
}