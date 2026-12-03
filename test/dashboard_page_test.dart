import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:simaru/controllers/auth_controller.dart';
import 'package:simaru/routes/app_routes.dart';
import 'package:simaru/services/api_service.dart';

class _FakeApiService extends ApiService {
  @override
  void onInit() {}

  @override
  Future<Response> getDashboard() async => const Response(
        statusCode: 200,
        body: {
          'data': {
            'total_user': 12,
            'total_ruangan': 8,
            'total_booking': 5,
            'ruangan_tersedia': 6,
          }
        },
      );

  @override
  Future<Response> getProfile() async => const Response(
        statusCode: 200,
        body: {'id': 7, 'name': 'Rina Pengelola', 'email': 'rina@simaru.test'},
      );

  @override
  Future<Response> logout() async => const Response(statusCode: 200, body: {});
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (_) async => Directory.systemTemp.path,
    );
    await GetStorage.init();
  });

  setUp(() {
    Get.testMode = true;
    Get.put<ApiService>(_FakeApiService());
    Get.put(AuthController());
  });

  tearDown(Get.reset);

  testWidgets('5 tabs render via DashboardBinding and interactive controls work', (tester) async {
    await tester.pumpWidget(
      GetMaterialApp(initialRoute: AppRoutes.dashboard, getPages: AppRoutes.pages),
    );
    await tester.pumpAndSettle();

    // Tab 1: Beranda (/api/dashboard + greeting /api/user)
    expect(find.text('Halo, Rina Pengelola'), findsOneWidget);
    expect(find.text('6'), findsOneWidget);
    expect(find.text('dari 8 ruangan siap dipakai'), findsOneWidget);

    // Tab 2: Ruangan + filter
    await tester.tap(find.text('Ruangan'));
    await tester.pumpAndSettle();
    expect(find.text('Lab Komputer 1'), findsOneWidget);
    await tester.tap(find.text('Digunakan'));
    await tester.pumpAndSettle();
    expect(find.text('Auditorium Barat'), findsOneWidget);
    expect(find.text('Lab Komputer 1'), findsNothing);
    await tester.tap(find.text('Tersedia').first);
    await tester.pumpAndSettle();
    expect(find.text('Auditorium Barat'), findsNothing);

    // Tab 3: Booking + batalkan + tambah via modal
    await tester.tap(find.text('Booking'));
    await tester.pumpAndSettle();
    expect(find.text('Praktikum Pemrograman Mobile'), findsOneWidget);
    await tester.tap(find.text('Batalkan Pengajuan').first);
    await tester.pumpAndSettle();
    expect(find.text('Praktikum Pemrograman Mobile'), findsNothing);

    await tester.tap(find.text('Ajukan'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextFormField, 'Keperluan Kegiatan'), 'Rapat Uji Widget');
    await tester.tap(find.text('Simpan Pengajuan'));
    await tester.pumpAndSettle();
    expect(find.text('Rapat Uji Widget'), findsOneWidget);

    // Tab 4: Jadwal + filter hari Jumat (empty state)
    await tester.tap(find.text('Jadwal'));
    await tester.pumpAndSettle();
    expect(find.text('Praktikum Basis Data'), findsOneWidget);
    await tester.tap(find.text('Jumat'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Belum ada jadwal pemakaian'), findsOneWidget);

    // Tab 5: Profil (/api/user + detail akses)
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    expect(find.text('rina@simaru.test'), findsNWidgets(2));
    expect(find.text('7'), findsOneWidget);
    expect(find.text('Detail Akses'), findsOneWidget);
  });
}
