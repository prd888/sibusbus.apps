
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  static const Color orange = Color(0xFFFF9500);
  static const Color background = Color(0xFFF5F5F7);
  static const Color dark = Color(0xFF1D1D1F);
  static const Color grey = Color(0xFF86868B);

  @override
  Widget build(BuildContext context) {
    final ProfileController controller = Get.put(ProfileController());

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // PROFILE
              Center(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 20,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 32,
                        backgroundColor: Color(0xFFFFF1DD),
                        child: Icon(
                          Icons.person_rounded,
                          size: 36,
                          color: orange,
                        ),
                      ),
                      const SizedBox(height: 12),

                      Obx(
                        () => Text(
                          controller.name.value.isEmpty
                              ? 'Pengguna'
                              : controller.name.value,
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w700,
                            color: dark,
                          ),
                        ),
                      ),

                      const SizedBox(height: 5),

                      Obx(
                        () => Text(
                          controller.email.value,
                          style: const TextStyle(
                            fontSize: 13,
                            color: grey,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Obx(
                        () => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF3E0),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            controller.role.value.isEmpty
                                ? 'User'
                                : controller.role.value.toUpperCase(),
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: orange,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 28),

              const Text(
                'Informasi Akun',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                  color: dark,
                ),
              ),

              const SizedBox(height: 14),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 17),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Obx(
                      () => _infoItem(
                        Icons.badge_outlined,
                        'ID Pengguna',
                        controller.id.value == 0
                            ? '-'
                            : controller.id.value.toString(),
                      ),
                    ),

                    _separator(),

                    Obx(
                      () => _infoItem(
                        Icons.person_outline,
                        'Nama Lengkap',
                        controller.name.value,
                      ),
                    ),

                    _separator(),

                    Obx(
                      () => _infoItem(
                        Icons.mail_outline,
                        'Email',
                        controller.email.value,
                      ),
                    ),

                    _separator(),

                    Obx(
                      () => _infoItem(
                        Icons.shield_outlined,
                        'Role',
                        controller.role.value,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // REFRESH
              Center(
                child: Obx(
                  () => TextButton.icon(
                    onPressed: controller.isLoading.value
                        ? null
                        : controller.getUser,
                    icon: const Icon(
                      Icons.refresh_rounded,
                      color: orange,
                      size: 19,
                    ),
                    label: Text(
                      controller.isLoading.value
                          ? 'Memuat...'
                          : 'Refresh Profil',
                      style: const TextStyle(
                        color: dark,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // LOGOUT
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Get.dialog(
                      AlertDialog(
                        title: const Text('Logout'),
                        content: const Text(
                          'Apakah kamu yakin ingin keluar?',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Get.back(),
                            child: const Text('Batal'),
                          ),
                          TextButton(
                            onPressed: () async {
                              Get.back();
                              await controller.temp.erase();
                              Get.offAllNamed('/login');
                            },
                            child: const Text(
                              'Logout',
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.logout_rounded,
                    size: 19,
                    color: Colors.red,
                  ),
                  label: const Text(
                    'Logout',
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: BorderSide.none,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _separator() {
    return const Divider(
      height: 1,
      thickness: 0.5,
      color: Color(0xFFE5E5EA),
      indent: 40,
    );
  }

  Widget _infoItem(
    IconData icon,
    String title,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Icon(icon, color: orange, size: 21),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    color: grey,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value.isEmpty ? '-' : value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: dark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
