import 'dart:convert';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:sibusbus/binding/dashboard.dart';

class DashboardController extends GetxController {
  final temp = GetStorage();
  var isLoading = false.obs;
  var username = ''.obs;
  var email = ''.obs;
  var token = ''.obs;
  var totalUser = 0.obs;
  var totalRuangan = 0.obs;
  var totalBooking = 0.obs;
  var tersedia = 0.obs;

  @override
  void onInit() {
    super.onInit();
    username.value = temp.read('username') ?? '';
    email.value = temp.read('email') ?? '';
    token.value = temp.read('token') ?? '';
    dashboard();
  }

  void dashboard() async {
    if (isLoading.value) return;
    isLoading.value = true;
    try{

      final response = await http.get(
        Uri.parse('http://127.0.0.1:8000/api/Dashboard'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${token.value}',
        },
      );


      final Map<String, dynamic> responseBody = json.decode(response.body);
      DashboardModel data = DashboardModel.fromJson(responseBody);

      if (response.statusCode == 200) {
        totalUser.value = data.totalUser;
        totalRuangan.value = data.totalRuangan;
        totalBooking.value = data.totalBooking;
        tersedia.value = data.ruanganTersedia;
        isLoading.value = false;      
      }

    } catch(e){
      print(e);
      isLoading.value = false;
    }
  }
}