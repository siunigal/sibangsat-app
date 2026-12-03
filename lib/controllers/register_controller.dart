import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class RegisterController extends GetxController {
  // Tempat menaruh logika/state halaman Register nantinya
  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  void register() async {
    // Register
    try {
      // Mengirim data ke API
      final response = await http.post(
        Uri.parse('http://127.0.0.1:8000/api/register'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'name': nameController.text,
          'email': emailController.text,
          'password': passwordController.text,
        }),
      );
      // Jika sukses, tampilkan halaman dashboard
      //import 'package:flutter/material.dart' untuk warna;
      final responseBody = jsonDecode(response.body);
      if (response.statusCode == 200) {
        Get.snackbar(
          "Succes", //title
          "Registrasi berhasil!", //message
          snackPosition: SnackPosition.BOTTOM, 
          backgroundColor: Colors.green,
          colorText: Colors.white
        );
        Get.offAllNamed('/login');
      } else {
        Get.snackbar(
          "Error", //title
          "Gagal registrasi! " + responseBody['message'], //message
          snackPosition: SnackPosition.BOTTOM, 
          backgroundColor: Colors.red,
          colorText: Colors.white
        );
      }
      // Jika gagal, tampilkan error
    } catch (e) {
      print(e);
    }
  }
}