import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:simaru/controllers/auth_controller.dart';

import '../routes/app_routes.dart';
import '../services/api_service.dart';

class RegisterController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();
  final box = GetStorage();

  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var confirmPasswordController = TextEditingController();
  var isLoading = false.obs;

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  // --- Fungsi Validasi Input ---
  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Nama lengkap tidak boleh kosong';
    }
    return null;
  }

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

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Konfirmasi password tidak boleh kosong';
    }
    if (value != passwordController.text) {
      return 'Konfirmasi password tidak cocok';
    }
    return null;
  }

  Future<void> register() async {
    // Validasi setiap field sebelum memanggil API
    final nameError = validateName(nameController.text);
    if (nameError != null) {
      Get.snackbar(
        "Validasi Gagal",
        nameError,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    final emailError = validateEmail(emailController.text);
    if (emailError != null) {
      Get.snackbar(
        "Validasi Gagal",
        emailError,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    final passwordError = validatePassword(passwordController.text);
    if (passwordError != null) {
      Get.snackbar(
        "Validasi Gagal",
        passwordError,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    final confirmPasswordError =
        validateConfirmPassword(confirmPasswordController.text);
    if (confirmPasswordError != null) {
      Get.snackbar(
        "Validasi Gagal",
        confirmPasswordError,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading.value = true;

      final response = await _apiService.register({
        'name': nameController.text.trim(),
        'email': emailController.text.trim(),
        'password': passwordController.text,
        'password_confirmation': confirmPasswordController.text,
      });

      if (response.statusCode == 201) {
        final token = response.body['data']['access_token'];
        final user = response.body['data']['user'];

        await box.write('token', token);

        // Update shared AuthController state
        final authController = Get.find<AuthController>();
        authController.updateUser(user);

        Get.snackbar(
          "Success",
          "Akun berhasil dibuat!",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        Get.offAllNamed(AppRoutes.dashboard);
      } else {
        String errorMessage = response.body?['message'] ?? 'Registrasi gagal';
        if (response.body?['errors'] != null) {
          final errors = response.body['errors'] as Map<String, dynamic>;
          errorMessage = errors.values.first[0];
        }

        Get.snackbar(
          "Error",
          errorMessage,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      debugPrint('Register error: $e');
      Get.snackbar("Error", "Gagal terhubung ke server");
    } finally {
      isLoading.value = false;
    }
  }
}
