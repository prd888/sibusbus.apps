
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class RegisterController extends GetxController {
  final namaController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;

  Future<void> register() async {
    final nama = namaController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (nama.isEmpty || email.isEmpty || password.isEmpty) {
      Get.snackbar(
        'Peringatan',
        'Semua kolom harus diisi.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (isLoading.value) return;
    isLoading.value = true;

    try {
      final response = await http.post(
        Uri.parse('http://localhost:8000/api/register'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'name': nama,
          'email': email,
          'password': password,
        }),
      );

      final responseBody = jsonDecode(response.body);

      if (response.statusCode == 201 ||
          response.statusCode == 200) {
        Get.snackbar(
          'Berhasil',
          'Registrasi berhasil!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        namaController.clear();
        emailController.clear();
        passwordController.clear();

        Get.offNamed('/login');
      } else {
        Get.snackbar(
          'Registrasi Gagal',
          responseBody['message']?.toString() ??
              'Registrasi gagal.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      debugPrint('Register error: $e');

      Get.snackbar(
        'Koneksi Gagal',
        'Tidak dapat terhubung ke server Laravel.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    namaController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
