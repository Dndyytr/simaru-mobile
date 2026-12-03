import 'package:get/get.dart';

class ScheduleController extends GetxController {
  static const days = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat'];
  final selectedDay = 'Senin'.obs;

  final schedules = <Map<String, String>>[
    {'hari': 'Senin', 'jam': '08:00 - 10:00', 'ruangan': 'Lab Komputer 1', 'kegiatan': 'Praktikum Basis Data', 'unit': 'Prodi Informatika'},
    {'hari': 'Senin', 'jam': '13:00 - 15:00', 'ruangan': 'Auditorium Barat', 'kegiatan': 'Pembekalan Magang', 'unit': 'Kemahasiswaan'},
    {'hari': 'Selasa', 'jam': '09:00 - 11:00', 'ruangan': 'Ruang Seminar 204', 'kegiatan': 'Seminar Proposal', 'unit': 'Fakultas Teknik'},
    {'hari': 'Rabu', 'jam': '10:00 - 12:00', 'ruangan': 'Ruang Rapat Utama', 'kegiatan': 'Rapat Evaluasi Ruangan', 'unit': 'Bagian Umum'},
    {'hari': 'Kamis', 'jam': '14:00 - 16:00', 'ruangan': 'Lab Komputer 1', 'kegiatan': 'Pelatihan Jaringan', 'unit': 'UPT Komputer'},
  ].obs;

  List<Map<String, String>> get filteredSchedules =>
      schedules.where((s) => s['hari'] == selectedDay.value).toList();
}
