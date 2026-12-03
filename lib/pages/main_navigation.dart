
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/navigation_controller.dart';
import '../widgets/bottom_navbar.dart';

import 'dashboard_page.dart';
import 'booking_page.dart';
import 'profile_page.dart';

class MainNavigation extends StatelessWidget {
  const MainNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final NavigationController controller =
        Get.put(NavigationController());

    final List<Widget> pages = [
      const DashboardPage(),
      const BookingPage(),
      const ProfilePage(),
    ];

    return Obx(
      () => Scaffold(
        body: IndexedStack(
          index: controller.selectedIndex.value,
          children: pages,
        ),
        bottomNavigationBar: BottomNavbar(
          selectedIndex: controller.selectedIndex.value,
          onItemTapped: controller.changePage,
        ),
      ),
    );
  }
}
