
import 'dart:convert';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

class ProfileController extends GetxController {
  final temp = GetStorage();

  var isLoading = false.obs;
  var id = 0.obs;
  var name = ''.obs;
  var email = ''.obs;
  var role = ''.obs;

  @override
  void onInit() {
    super.onInit();
    getUser();
  }

  Future<void> getUser() async {
    if (isLoading.value) return;

    isLoading.value = true;

    try {
      final token = temp.read('token');

      if (token == null || token.toString().isEmpty) {
        Get.snackbar(
          'Gagal',
          'Token tidak ditemukan. Silakan login kembali.',
        );
        return;
      }

      final response = await http.get(
        Uri.parse('http://127.0.0.1:8000/api/user'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody =
            json.decode(response.body);

        id.value = responseBody['id'] ?? 0;
        name.value = responseBody['name'] ?? '';
        email.value = responseBody['email'] ?? '';
        role.value = responseBody['role'] ?? '';
      } else {
        Get.snackbar(
          'Gagal',
          'Tidak dapat mengambil informasi pengguna.',
        );
      }
    } catch (e) {
      Get.snackbar('Error', 'Terjadi kesalahan: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
