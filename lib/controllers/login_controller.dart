import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:simaru/controllers/auth_controller.dart';

import '../routes/app_routes.dart';
import '../services/api_service.dart';

class LoginController extends GetxController {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  final box = GetStorage();
  final ApiService _apiService = Get.find<ApiService>();

  var isLoading = false.obs;

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  // --- Fungsi Validasi Input ---
  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email tidak boleh kosong';
    }
    if (!GetUtils.isEmail(value.trim())) {
      return 'Format email tidak valid';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password tidak boleh kosong';
    }
    if (value.length < 8) {
      return 'Password minimal 8 karakter';
    }
    return null;
  }

  // Fungsi Login
  Future<void> login(String email, String password) async {
    // Validasi input sebelum request ke API
    final emailError = validateEmail(email);
    if (emailError != null) {
      Get.snackbar(
        "Validasi Gagal",
        emailError,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    final passwordError = validatePassword(password);
    if (passwordError != null) {
      Get.snackbar(
        "Validasi Gagal",
        passwordError,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading.value = true;
      final response = await _apiService.login({
        'email': email.trim(),
        'password': password,
      });

      if (response.statusCode == 200) {
        final token = response.body['data']['access_token'];
        final user = response.body['data']['user'];

        await box.write('token', token);
        await box.write('username', user['name'] ?? user['email'] ?? '');
        await box.write('email', user['email'] ?? '');
        await box.write('user', user);

        final authController = Get.find<AuthController>();
        authController.updateUser(user);

        Get.snackbar(
          "Success",
          "Selamat Datang!",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        Get.offAllNamed(AppRoutes.dashboard);
      } else {
        Get.snackbar(
          'Login Gagal',
          response.body?['message'] ?? 'Email atau password salah',
          backgroundColor: Colors.red.shade100,
        );
      }
    } catch (e) {
      debugPrint('Login failed: $e');
      Get.snackbar("Error", "Gagal terhubung ke server");
    } finally {
      isLoading.value = false;
    }
  }
}
