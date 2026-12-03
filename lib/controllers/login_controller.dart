import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';

class LoginController extends GetxController {
  final TextEditingController usernameController =
      TextEditingController();
  final temp = GetStorage(); // Inisialisasi GetStorage
    

  final TextEditingController passwordController =
      TextEditingController();

  void login() async {
    try {
      final response = await http.post(
        Uri.parse('http://localhost:8000/api/login'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'email': usernameController.text.trim(),
          'password': passwordController.text,
        }),
      );

      final responseBody = jsonDecode(response.body);

      if (response.statusCode == 200) {
       temp.write ('username', responseBody['user']['name']);
       temp.write ('email', responseBody['user']['email']);
       temp.write ('token', responseBody['access_token']);
        Get.snackbar(
          'Success',
          'Selamat datang, ${responseBody['user']['name']}!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        Get.offNamed('/dashboard');
      } else {
        final pesan =
            responseBody['message']?.toString() ??
                'Silakan periksa email dan password.';

        Get.snackbar(
          'Error',
          'Login gagal. $pesan',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      debugPrint('Login error: $e');

      Get.snackbar(
        'Error',
        'Tidak dapat terhubung ke server Laravel.',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
