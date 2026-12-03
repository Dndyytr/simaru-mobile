import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ApiService extends GetConnect {
  final box = GetStorage();

  @override
  void onInit() {
    // Gunakan 10.0.2.2 jika memakai Emulator Android
    httpClient.baseUrl = 'http://127.0.0.1:8000/api';
    httpClient.timeout = const Duration(seconds: 15);

    // Otomatis pasang Header di semua request
    httpClient.addRequestModifier<dynamic>((request) {
      request.headers['Accept'] = 'application/json';

      final token = box.read('token');
      if (token != null) {
        request.headers['Authorization'] = 'Bearer $token';
      }
      return request;
    });

    super.onInit();
  }

  Future<Response> register(Map<String, dynamic> data) => post('/register', data);
  Future<Response> login(Map<String, dynamic> data) => post('/login', data);
  Future<Response> getProfile() => get('/user');
  Future<Response> logout() => post('/logout', {});
  Future<Response> getDashboard() => get('/dashboard');
}