import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'controllers/auth_controller.dart';
import 'routes/app_routes.dart';
import 'services/api_service.dart';

void main() async {
  await GetStorage.init();
  // Register services before runApp
  Get.put(ApiService(), permanent: true);
  Get.put(AuthController(), permanent: true);

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GetX Navigation',
      // Tentukan rute awal berdasarkan status token
      initialRoute: AppRoutes.initial,
      // Daftarkan semua rute di sini
      getPages: AppRoutes.pages,
    );
  }
}
