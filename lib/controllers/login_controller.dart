import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';

class LoginController extends GetxController {
  // Tempat menaruh logika/state halaman Login nantinya
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var isLoading = false.obs;
  final tempStorage = GetStorage();

  void login() async {
    // Login
    isLoading.value = true;

    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar(
        "Error", //title
        "Email dan Password tidak boleh kosong!", //message
        snackPosition: SnackPosition.BOTTOM, 
        backgroundColor: Colors.red,
        colorText: Colors.white
      );
      return;
    }
    if (!isLoading.value) return;

    try {
      // Mengirim data ke API
      final response = await http.post(
        Uri.parse('http://127.0.0.1:8000/api/login'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'email': emailController.text,
          'password': passwordController.text,
        }),
      );
      // Jika sukses, tampilkan halaman dashboard
      //import 'package:flutter/material.dart' untuk warna;
      final responseBody = jsonDecode(response.body);
      if (response.statusCode == 200) {
        tempStorage.write('username', responseBody['user']['name']);
        tempStorage.write('email', responseBody['user']['email']);
        tempStorage.write('token', responseBody['access_token']);
        Get.snackbar(
          "Succes", //title
          "Selamat Datang! " + responseBody['user']['name'], //message
          snackPosition: SnackPosition.BOTTOM, 
          backgroundColor: Colors.green,
          colorText: Colors.white
        );
        isLoading.value = false;
        Get.offAllNamed('/dashboard');
      } else {
        Get.snackbar(
          "Error", //title
          "Gagal login! " + responseBody['message'], //message
          snackPosition: SnackPosition.BOTTOM, 
          backgroundColor: Colors.red,
          colorText: Colors.white
        );
        isLoading.value = false;
      }
      // Jika gagal, tampilkan error
    } catch (e) {
      print(e);
      isLoading.value = false;
    }
  }
}