import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../services/api_service.dart';

class DashboardController extends GetxController {
  final tabIndex = 0.obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  final totalUser = 0.obs;
  final totalRuangan = 0.obs;
  final totalBooking = 0.obs;
  final ruanganTersedia = 0.obs;

  @override
  void onInit() {
    super.onInit();
    dashboard();
  }

  void setTab(int index) => tabIndex.value = index;

  Future<void> dashboard() async {
    if (isLoading.value) return;
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await Get.find<ApiService>().getDashboard();
      debugPrint('Dashboard Response: ${response.body}');

      if (response.statusCode == 200 && response.body is Map) {
        final data = (response.body['data'] as Map<String, dynamic>?) ?? {};
        totalUser.value = (data['total_user'] ?? data['totalUser'] ?? 0).toInt();
        totalRuangan.value = (data['total_ruangan'] ?? data['totalRuangan'] ?? 0).toInt();
        totalBooking.value = (data['total_booking'] ?? data['totalBooking'] ?? 0).toInt();
        ruanganTersedia.value = (data['ruangan_tersedia'] ?? data['ruanganTersedia'] ?? 0).toInt();
      } else {
        errorMessage.value = 'Gagal memuat ringkasan (${response.statusCode ?? 'offline'})';
      }
    } catch (e) {
      debugPrint('Error fetching dashboard data: $e');
      errorMessage.value = 'Tidak dapat terhubung ke server dashboard';
    } finally {
      isLoading.value = false;
    }
  }
}
