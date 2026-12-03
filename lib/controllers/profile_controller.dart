import 'package:get/get.dart';

import 'auth_controller.dart';

class ProfileController extends GetxController {
  final AuthController _auth = Get.find<AuthController>();

  RxMap<String, dynamic> get user => _auth.user;
  RxBool get isLoading => _auth.isLoading;
  RxString get errorMessage => _auth.errorMessage;

  @override
  void onInit() {
    super.onInit();
    Future.microtask(_auth.fetchProfile);
  }

  Future<void> fetchProfile() => _auth.fetchProfile();
  Future<void> logout() => _auth.logout();
}
