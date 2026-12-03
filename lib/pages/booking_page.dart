import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/booking_controller.dart';
import '../controllers/dashboard_controller.dart';
import '../controllers/rooms_controller.dart';
import '../widgets/simaru_ui.dart';

class BookingPage extends StatelessWidget {
  const BookingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final BookingController controller = Get.find<BookingController>();

    return Obx(() => ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: SimaruUI.header('Daftar Booking', 'Pantau status pengajuan peminjaman')),
                const SizedBox(width: 12),
                SizedBox(
                  height: 44,
                  child: ElevatedButton.icon(
                    onPressed: () => showBookingSheet(context),
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Ajukan'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: SimaruUI.teal,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (controller.bookings.isEmpty)
              SimaruUI.stateBox(
                'Belum ada pengajuan peminjaman ruangan.',
                actionLabel: 'Buat Pengajuan',
                onAction: () => showBookingSheet(context),
              ),
            ...List.generate(controller.bookings.length, (i) {
              final b = controller.bookings[i];
              final approved = b['status'] == 'Disetujui';
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: SimaruUI.card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text(b['ruangan'] ?? '-', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: SimaruUI.ink))),
                          SimaruUI.badge(b['status'] ?? '-', approved ? SimaruUI.green : SimaruUI.amber),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text('Waktu: ${b['waktu']}', style: const TextStyle(fontSize: 13, color: SimaruUI.muted)),
                      const SizedBox(height: 4),
                      Text(b['keperluan'] ?? '-', style: const TextStyle(fontSize: 14, color: SimaruUI.ink)),
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerRight,
                        child: SizedBox(
                          height: 44,
                          child: TextButton(
                            onPressed: () => controller.removeBooking(i),
                            style: TextButton.styleFrom(foregroundColor: SimaruUI.red),
                            child: const Text('Batalkan Pengajuan'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ));
  }

  static void showBookingSheet(BuildContext context, {String? initialRoom}) {
    final bookingCtrl = Get.find<BookingController>();
    final rooms = Get.find<RoomsController>().rooms;
    String selectedRoom = initialRoom ?? rooms.first['nama'].toString();
    String time = 'Rabu, 10:00 - 12:00';
    String purpose = '';

    Get.bottomSheet(
      StatefulBuilder(
        builder: (ctx, setSheetState) => Container(
          padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(ctx).viewInsets.bottom + 20),
          decoration: const BoxDecoration(
            color: SimaruUI.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Ajukan Peminjaman Ruangan', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: SimaruUI.ink)),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  initialValue: selectedRoom,
                  decoration: const InputDecoration(labelText: 'Pilih Ruangan', border: OutlineInputBorder()),
                  items: rooms
                      .map((r) => DropdownMenuItem(value: r['nama'].toString(), child: Text(r['nama'].toString())))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setSheetState(() => selectedRoom = v);
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  initialValue: time,
                  onChanged: (v) => time = v,
                  decoration: const InputDecoration(labelText: 'Hari & Jam Pemakaian', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  onChanged: (v) => purpose = v,
                  decoration: const InputDecoration(labelText: 'Keperluan Kegiatan', hintText: 'Contoh: Rapat Koordinasi', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      if (purpose.trim().isEmpty || time.trim().isEmpty) {
                        Get.snackbar('Validasi', 'Waktu dan keperluan wajib diisi', backgroundColor: SimaruUI.amber, colorText: Colors.white);
                        return;
                      }
                      bookingCtrl.addBooking(selectedRoom, time.trim(), purpose.trim());
                      Get.back();
                      Get.find<DashboardController>().setTab(2);
                      Get.snackbar('Tersimpan', 'Pengajuan peminjaman berhasil ditambahkan', backgroundColor: SimaruUI.teal, colorText: Colors.white);
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: SimaruUI.teal, foregroundColor: Colors.white, elevation: 0),
                    child: const Text('Simpan Pengajuan'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }
}
