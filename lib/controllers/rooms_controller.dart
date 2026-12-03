import 'package:get/get.dart';

class RoomsController extends GetxController {
  final roomFilter = 'Semua'.obs;
  final roomQuery = ''.obs;

  final rooms = <Map<String, dynamic>>[
    {'nama': 'Lab Komputer 1', 'lokasi': 'Gedung B Lt. 2', 'kapasitas': 36, 'fasilitas': 'PC, Proyektor, AC', 'tersedia': true},
    {'nama': 'Ruang Rapat Utama', 'lokasi': 'Gedung A Lt. 3', 'kapasitas': 18, 'fasilitas': 'Layar TV, Audio, AC', 'tersedia': true},
    {'nama': 'Auditorium Barat', 'lokasi': 'Gedung C Lt. 1', 'kapasitas': 120, 'fasilitas': 'Panggung, Sound System', 'tersedia': false},
    {'nama': 'Ruang Seminar 204', 'lokasi': 'Gedung B Lt. 2', 'kapasitas': 45, 'fasilitas': 'Proyektor, Papan Tulis', 'tersedia': true},
  ].obs;

  List<Map<String, dynamic>> get filteredRooms {
    final q = roomQuery.value.trim().toLowerCase();
    return rooms.where((r) {
      final matchFilter = roomFilter.value == 'Semua' ||
          (roomFilter.value == 'Tersedia' && r['tersedia'] == true) ||
          (roomFilter.value == 'Digunakan' && r['tersedia'] == false);
      final matchQuery = q.isEmpty ||
          r['nama'].toString().toLowerCase().contains(q) ||
          r['lokasi'].toString().toLowerCase().contains(q);
      return matchFilter && matchQuery;
    }).toList();
  }

  void resetFilter() {
    roomFilter.value = 'Semua';
    roomQuery.value = '';
  }
}
