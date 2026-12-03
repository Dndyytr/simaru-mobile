import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../services/api_service.dart';
import '../routes/app_routes.dart';

class AuthController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();
  final box = GetStorage();

  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var user = <String, dynamic>{}.obs;

  @override
  void onInit() {
    super.onInit();
    // Gunakan fungsi ambil data user dari GetStorage saat controller dimuat
    getUser();
  }

  void updateUser(Map<String, dynamic>? userData) {
    user.value = userData ?? {};
    if (userData != null) {
      box.write('user', userData);
    } else {
      box.remove('user');
    }
  }

  // Ambil data user terbaru dari endpoint /api/user
  Future<void> fetchProfile() async {
    if (isLoading.value) return;
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final response = await _apiService.getProfile();
      if (response.statusCode == 200 && response.body is Map) {
        final body = Map<String, dynamic>.from(response.body as Map);
        final data = body['data'] is Map
            ? Map<String, dynamic>.from(body['data'] as Map)
            : body;
        updateUser(data);
      } else if (response.statusCode == 401) {
        await box.remove('token');
        await box.remove('user');
        user.clear();
        Get.offAllNamed(AppRoutes.login);
      } else {
        errorMessage.value = 'Gagal memuat profil (${response.statusCode ?? 'offline'})';
      }
    } catch (_) {
      errorMessage.value = 'Tidak dapat terhubung ke server';
    } finally {
      isLoading.value = false;
    }
  }

  // Fungsi Ambil Data User menggunakan metode GetStorage
  void getUser() {
    final storedUser = box.read('user');
    if (storedUser != null && storedUser is Map) {
      user.value = Map<String, dynamic>.from(storedUser);
    }
  }

  // Fungsi Logout
  Future<void> logout() async {
    try {
      isLoading.value = true;
      await _apiService.logout();
    } finally {
      await box.remove('token');
      await box.remove('user');
      user.clear();
      isLoading.value = false;
      Get.offAllNamed(AppRoutes.login);
    }
  }
}
