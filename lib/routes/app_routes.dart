import 'package:get/get.dart';

import '../binding/dashboard_binding.dart';
import '../pages/dashboard_page.dart';
import '../pages/login_page.dart';
import '../pages/register_page.dart';

class AppRoutes {
  // Daftar nama route
  static const String login = '/login';
  static const String register = '/register';
  static const String dashboard = '/dashboard';

  static const String initial = login;

  // Daftar halaman GetPage
  static final List<GetPage> pages = [
    GetPage(
      name: login,
      page: () => LoginPage(),
    ),
    GetPage(
      name: register,
      page: () => RegisterPage(),
    ),
    GetPage(
      name: dashboard,
      page: () => const DashboardPage(),
      binding: DashboardBinding(),
    ),
  ];
}