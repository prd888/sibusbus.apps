
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/dashboard_controller.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  static const Color background = Color(0xFFF5F5F7);
  static const Color dark = Color(0xFF1D1D1F);
  static const Color grey = Color(0xFF86868B);
  static const Color orange = Color(0xFFFF9500);

  @override
  Widget build(BuildContext context) {
    final DashboardController controller =
        Get.find<DashboardController>();

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Beranda',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: dark,
                      letterSpacing: -0.8,
                    ),
                  ),
                  IconButton(
                    onPressed: controller.dashboard,
                    icon: const Icon(
                      Icons.refresh_rounded,
                      color: dark,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // WELCOME
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Selamat datang,',
                      style: TextStyle(
                        fontSize: 13,
                        color: grey,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Obx(
                      () => Text(
                        controller.username.value.isEmpty
                            ? 'Pengguna'
                            : controller.username.value,
                        style: const TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.w700,
                          color: dark,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // RINGKASAN
              const Text(
                'Ringkasan',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: dark,
                ),
              ),

              const SizedBox(height: 12),

              Obx(
                () => controller.isLoading.value
                    ? const LinearProgressIndicator(
                        color: orange,
                        backgroundColor: Color(0xFFE5E5EA),
                      )
                    : const SizedBox.shrink(),
              ),

              const SizedBox(height: 10),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.45,
                children: [
                  Obx(
                    () => _statCard(
                      'Total User',
                      controller.totalUser.value,
                      Icons.people_outline_rounded,
                      const Color(0xFF007AFF),
                    ),
                  ),
                  Obx(
                    () => _statCard(
                      'Total Ruangan',
                      controller.totalRuangan.value,
                      Icons.meeting_room_outlined,
                      const Color(0xFF34A853),
                    ),
                  ),
                  Obx(
                    () => _statCard(
                      'Total Booking',
                      controller.totalBooking.value,
                      Icons.calendar_month_outlined,
                      const Color(0xFFAF52DE),
                    ),
                  ),
                  Obx(
                    () => _statCard(
                      'Ruangan Tersedia',
                      controller.tersedia.value,
                      Icons.door_front_door_outlined,
                      orange,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statCard(
    String title,
    int value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 19,
            color: color,
          ),
          const SizedBox(height: 5),
          Text(
            value.toString(),
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: dark,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              color: grey,
            ),
          ),
        ],
      ),
    );
  }
}
