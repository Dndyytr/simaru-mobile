import 'package:get/get.dart';

class BookingController extends GetxController {
  final bookings = <Map<String, String>>[
    {'ruangan': 'Lab Komputer 1', 'waktu': 'Senin, 09:00 - 11:00', 'keperluan': 'Praktikum Pemrograman Mobile', 'status': 'Disetujui'},
    {'ruangan': 'Ruang Rapat Utama', 'waktu': 'Selasa, 13:30 - 15:00', 'keperluan': 'Koordinasi Jadwal Semester', 'status': 'Menunggu'},
  ].obs;

  void addBooking(String ruangan, String waktu, String keperluan) {
    bookings.insert(0, {
      'ruangan': ruangan,
      'waktu': waktu,
      'keperluan': keperluan,
      'status': 'Menunggu',
    });
  }

  void removeBooking(int index) {
    if (index >= 0 && index < bookings.length) bookings.removeAt(index);
  }
}
