
import 'package:get/get.dart';

import '../controllers/login_controller.dart';
import '../controllers/register_controller.dart';
import '../controllers/dashboard_controller.dart';

import '../pages/login_page.dart';
import '../pages/register_page.dart';
import '../pages/main_navigation.dart';

class AppPages {
  static const initial = '/login';

  static final routes = [
    // LOGIN
    GetPage(
      name: '/login',
      page: () => const LoginPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<LoginController>(
          () => LoginController(),
        );
      }),
    ),

    // REGISTER
    GetPage(
      name: '/register',
      page: () => const RegisterPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<RegisterController>(
          () => RegisterController(),
        );
      }),
    ),

    // DASHBOARD / MAIN NAVIGATION
    GetPage(
      name: '/dashboard',
      page: () => const MainNavigation(),
      binding: BindingsBuilder(() {
        Get.lazyPut<DashboardController>(
          () => DashboardController(),
        );
      }),
    ),
  ];
}
